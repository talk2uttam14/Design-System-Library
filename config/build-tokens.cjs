const fs = require('fs');
const path = require('path');

const ROOT = path.resolve(__dirname, '..');
const TOKENS = path.join(ROOT, 'tokens');
const OUT_DIR = path.join(ROOT, 'DSDesignSystem', 'DesignTokens');
const MASTER_OUT = path.join(ROOT, 'DSDesignSystem', 'master-design-system.json');

function getAllJson(dir) {
  const entries = fs.readdirSync(dir, { withFileTypes: true });
  return entries.flatMap(e => {
    const p = path.join(dir, e.name);
    if (e.isDirectory()) return getAllJson(p);
    if (e.isFile() && p.endsWith('.json')) return [p];
    return [];
  });
}

function flatten(node, parts = [], out = {}) {
  if (!node || typeof node !== 'object' || Array.isArray(node)) return out;
  if (node.hasOwnProperty('$type') && node.hasOwnProperty('$value')) {
    out[parts.join('.')] = { type: node.$type, value: String(node.$value) };
    return out;
  }
  for (const [k, v] of Object.entries(node)) {
    if (k.startsWith('$')) continue;
    flatten(v, [...parts, k], out);
  }
  return out;
}

function resolve(key, map, visited = new Set()) {
  const t = map[key];
  if (!t || visited.has(key)) return null;
  visited.add(key);
  const raw = t.value.trim();
  const m = raw.match(/^\{(.+)\}$/);
  if (m) return resolve(m[1].trim(), map, visited);
  return raw;
}

function swiftId(s) {
  return s.replace(/[^A-Za-z0-9_]/g, '_').replace(/^(\d)/, '_$1');
}

function camelCase(s) {
  let result = s
    .replace(/[^A-Za-z0-9 ]/g, ' ')
    .split(/\s+/)
    .filter(Boolean)
    .map((w, i) => i === 0 ? w.toLowerCase() : w.charAt(0).toUpperCase() + w.slice(1).toLowerCase())
    .join('');
  if (/^\d/.test(result)) result = '_' + result;
  return result;
}

function extractSemanticKeys(jsonObj, prefix = '') {
  const keys = [];
  for (const [k, v] of Object.entries(jsonObj)) {
    if (k.startsWith('$')) continue;
    const current = prefix ? `${prefix}.${k}` : k;
    if (v && typeof v === 'object' && v.$type && v.$value !== undefined) {
      keys.push({ path: current, type: v.$type });
    } else if (v && typeof v === 'object') {
      keys.push(...extractSemanticKeys(v, current));
    }
  }
  return keys;
}

function parsePx(val) {
  if (!val) return null;
  const n = parseFloat(val.replace('px', ''));
  return isNaN(n) ? null : n;
}

function resolveComponentValue(raw, tokenMap, compact) {
  const refMatch = raw.match(/^\{(.+)\}$/);
  if (refMatch) {
    const ref = refMatch[1].trim();
    // Try direct token map lookup
    if (tokenMap[ref]) {
      const n = parsePx(tokenMap[ref].value);
      if (n !== null) return n;
    }
    // Try "Category.Key" → look in compact JSON (e.g., "Corner-Radius.xs" → Corner Radius section, "Spacing.s" → Spacing section)
    const parts = ref.split('.');
    if (parts.length === 2) {
      const cat = parts[0].replace(/-/g, ' ');
      const key = parts[1];
      if (compact[cat] && compact[cat][key] && compact[cat][key].$value) {
        return parsePx(compact[cat][key].$value);
      }
      // Also try the semantic layer (Mobile.json) keys like "Corner-Radius.xs" → numeric via tokenMap
      for (const [k, v] of Object.entries(tokenMap)) {
        if (k.endsWith(`.${parts[0]}.${parts[1]}`) || k === ref) {
          const n = parsePx(v.value);
          if (n !== null) return n;
          // Recurse if it's a reference
          if (v.value.match(/^\{.+\}$/)) {
            return resolveComponentValue(v.value, tokenMap, compact);
          }
        }
      }
    }
    return null;
  }
  return parsePx(raw);
}

function build() {
  if (!fs.existsSync(TOKENS)) throw new Error('tokens/ not found');

  const files = getAllJson(TOKENS);
  const tokenMap = {};
  const masterSets = {};

  for (const f of files) {
    const raw = fs.readFileSync(f, 'utf8').trim();
    if (!raw) continue;
    const parsed = JSON.parse(raw);
    const setName = path.relative(TOKENS, f).replace(/\.json$/, '');
    masterSets[setName] = parsed;
    flatten(parsed, [], tokenMap);
  }

  fs.writeFileSync(MASTER_OUT, JSON.stringify({ tokenSets: masterSets }, null, 2), 'utf8');

  // --- DSVariables.swift: THE single generated file all components use ---
  const mobileFile = path.join(TOKENS, 'Typography', 'Mobile.json');
  const compactFile = path.join(TOKENS, 'Spacing and Radius', 'Compact.json');
  const lightFile = path.join(TOKENS, 'Mapped', 'Light.json');
  const darkFile = path.join(TOKENS, 'Mapped', 'Dark.json');

  const mobile = fs.existsSync(mobileFile) ? JSON.parse(fs.readFileSync(mobileFile, 'utf8')) : {};
  const compact = fs.existsSync(compactFile) ? JSON.parse(fs.readFileSync(compactFile, 'utf8')) : {};
  const light = fs.existsSync(lightFile) ? JSON.parse(fs.readFileSync(lightFile, 'utf8')) : {};
  const dark = fs.existsSync(darkFile) ? JSON.parse(fs.readFileSync(darkFile, 'utf8')) : {};

  let v = '';
  v += `import CoreFoundation\n\n`;
  v += `// ┌──────────────────────────────────────────────────────────────┐\n`;
  v += `// │  Auto-generated from Figma design tokens. DO NOT EDIT.     │\n`;
  v += `// │  Run: npm run build:tokens                                 │\n`;
  v += `// │  Source: tokens/Typography/Mobile.json                     │\n`;
  v += `// │          tokens/Spacing and Radius/Compact.json            │\n`;
  v += `// │          tokens/Mapped/Light.json & Dark.json              │\n`;
  v += `// └──────────────────────────────────────────────────────────────┘\n\n`;
  v += `enum DSVar {\n\n`;

  // --- Spacing ---
  const mobileSpacing = mobile['Spacing'] || {};
  v += `    // MARK: - Spacing\n`;
  v += `    enum spacing {\n`;
  const spacingSemantic = {};
  for (const [key, val] of Object.entries(mobileSpacing)) {
    if (!val.$value) continue;
    const ref = val.$value.replace(/^\{|\}$/g, '');
    const resolved = compact['Spacing'] && compact['Spacing'][ref.replace('Spacing.', '')] 
      ? parsePx(compact['Spacing'][ref.replace('Spacing.', '')].$value)
      : parsePx(val.$value);
    if (resolved !== null) {
      const name = camelCase(key);
      spacingSemantic[key] = { name, value: resolved };
      v += `        static let ${name}: CGFloat = ${resolved}\n`;
    }
  }
  v += `    }\n\n`;

  // --- Corner Radius ---
  const mobileRadius = mobile['Corner-Radius'] || {};
  v += `    // MARK: - Corner Radius\n`;
  v += `    enum radius {\n`;
  for (const [key, val] of Object.entries(mobileRadius)) {
    if (!val.$value) continue;
    const ref = val.$value.replace(/^\{|\}$/g, '');
    const raw = compact['Corner Radius'] && compact['Corner Radius'][ref.replace('Corner Radius.', '')]
      ? compact['Corner Radius'][ref.replace('Corner Radius.', '')].$value
      : val.$value;
    const num = parsePx(raw);
    if (num !== null) {
      v += `        static let ${camelCase(key)}: CGFloat = ${num}\n`;
    }
  }
  v += `    }\n\n`;

  // --- Font Sizes ---
  const mobileFontSize = mobile['Font Size'] || {};
  v += `    // MARK: - Font Size\n`;
  v += `    enum fontSize {\n`;
  for (const [key, val] of Object.entries(mobileFontSize)) {
    if (!val.$value) continue;
    const num = parsePx(val.$value);
    if (num !== null) {
      v += `        static let ${camelCase(key)}: CGFloat = ${num}\n`;
    }
  }
  v += `    }\n\n`;

  // --- Line Heights ---
  const mobileLineHeight = mobile['Font Line Height'] || {};
  v += `    // MARK: - Line Height\n`;
  v += `    enum lineHeight {\n`;
  for (const [key, val] of Object.entries(mobileLineHeight)) {
    if (!val.$value) continue;
    const num = parsePx(val.$value);
    if (num !== null) {
      v += `        static let ${camelCase(key)}: CGFloat = ${num}\n`;
    }
  }
  v += `    }\n\n`;

  // --- Font Weight ---
  const mobileFontWeight = mobile['Font Weight'] || {};
  v += `    // MARK: - Font Weight\n`;
  v += `    enum fontWeight {\n`;
  for (const [key, val] of Object.entries(mobileFontWeight)) {
    if (!val.$value) continue;
    v += `        static let ${camelCase(key)} = "${val.$value}"\n`;
  }
  v += `    }\n\n`;

  // --- Font Family ---
  const mobileFontFamily = mobile['Font Family'] || {};
  v += `    // MARK: - Font Family\n`;
  v += `    enum fontFamily {\n`;
  for (const [key, val] of Object.entries(mobileFontFamily)) {
    if (!val.$value) continue;
    v += `        static let ${camelCase(key)} = "${val.$value}"\n`;
  }
  v += `    }\n\n`;

  // --- Grid ---
  const mobileGrid = mobile['Grid'] || {};
  v += `    // MARK: - Grid\n`;
  v += `    enum grid {\n`;
  for (const [key, val] of Object.entries(mobileGrid)) {
    if (!val.$value) continue;
    const num = parsePx(val.$value);
    if (num !== null) {
      v += `        static let ${camelCase(key)}: CGFloat = ${num}\n`;
    }
  }
  v += `    }\n\n`;

  // --- Raw Spacing (from Compact for direct numeric access) ---
  const compactSpacing = compact['Spacing'] || {};
  v += `    // MARK: - Raw Spacing Scale (Compact)\n`;
  v += `    enum rawSpacing {\n`;
  const spacingKeys = Object.keys(compactSpacing).sort((a,b) => parseInt(a) - parseInt(b));
  for (const key of spacingKeys) {
    const val = compactSpacing[key];
    if (!val.$value) continue;
    const num = parsePx(val.$value);
    if (num !== null) {
      v += `        static let s${key}: CGFloat = ${num}\n`;
    }
  }
  v += `    }\n\n`;

  // --- Raw Corner Radius (from Compact) ---
  const compactRadius = compact['Corner Radius'] || {};
  v += `    // MARK: - Raw Corner Radius Scale (Compact)\n`;
  v += `    enum rawRadius {\n`;
  const radiusKeys = Object.keys(compactRadius).sort((a,b) => parseInt(a) - parseInt(b));
  for (const key of radiusKeys) {
    const val = compactRadius[key];
    if (!val.$value) continue;
    const num = parsePx(val.$value);
    if (num !== null) {
      v += `        static let r${key}: CGFloat = ${num}\n`;
    }
  }
  v += `    }\n\n`;

  // --- Semantic Color Paths ---
  v += `    // MARK: - Semantic Color Paths\n`;
  v += `    // These are token path keys for runtime resolution via DSTheme\n\n`;
  
  const lightKeys = extractSemanticKeys(light);
  const categories = {};
  for (const k of lightKeys.filter(k => k.type === 'color')) {
    const cat = k.path.split('.')[0];
    if (!categories[cat]) categories[cat] = [];
    categories[cat].push(k.path);
  }

  for (const [cat, paths] of Object.entries(categories).sort()) {
    v += `    enum color${cat.replace(/[^A-Za-z0-9]/g, '')} {\n`;
    for (const p of paths.sort()) {
      const leaf = p.split('.').slice(1).join('.');
      v += `        static let ${camelCase(leaf)} = "${p}"\n`;
    }
    v += `    }\n\n`;
  }

  // --- Component-level tokens (auto-read from tokens/Components/Components.json) ---
  const compFile = path.join(TOKENS, 'Components', 'Components.json');
  if (fs.existsSync(compFile)) {
    const compTokens = JSON.parse(fs.readFileSync(compFile, 'utf8'));
    v += `    // MARK: - Component Tokens (auto-generated from tokens/Components/Components.json)\n`;
    v += `    // When Figma updates a component property, re-export and run: npm run build:tokens\n\n`;

    for (const [compName, props] of Object.entries(compTokens)) {
      const enumName = 'comp' + compName.replace(/[^A-Za-z0-9]/g, '');
      v += `    enum ${enumName} {\n`;
      for (const [propName, propDef] of Object.entries(props)) {
        if (!propDef.$value) continue;
        const raw = propDef.$value.trim();
        const safeName = propName.replace(/^(\d)/, '_$1');
        if (propDef.$type === 'color') {
          v += `        static let ${safeName} = "${raw.replace(/^\{|\}$/g, '')}"\n`;
        } else {
          const resolved = resolveComponentValue(raw, tokenMap, compact);
          if (resolved === null) continue;
          v += `        static let ${safeName}: CGFloat = ${resolved}\n`;
        }
      }
      v += `    }\n\n`;
    }
  } else {
    v += `    // No tokens/Components/Components.json found — add component tokens for auto-generation\n`;
  }

  v += `}\n`;

  fs.mkdirSync(OUT_DIR, { recursive: true });
  fs.writeFileSync(path.join(OUT_DIR, 'DSVariables.swift'), v);

  // --- master-design-system.json already written above ---

  const stats = {
    spacing: Object.keys(mobileSpacing).length,
    radius: Object.keys(mobileRadius).length,
    fontSize: Object.keys(mobileFontSize).length,
    lineHeight: Object.keys(mobileLineHeight).length,
    colorPaths: lightKeys.filter(k => k.type === 'color').length,
  };

  console.log(`✓ DSVariables.swift generated:`);
  console.log(`  ${stats.spacing} spacing, ${stats.radius} radii, ${stats.fontSize} font sizes`);
  console.log(`  ${stats.lineHeight} line heights, ${stats.colorPaths} semantic color paths`);
  console.log(`✓ master-design-system.json → DSDesignSystem/`);
}

build();
