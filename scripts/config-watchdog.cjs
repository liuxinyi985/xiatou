#!/usr/bin/env node
/**
 * openclaw config watchdog
 * 监控 openclaw.json，发现废弃字段自动清除
 */

const fs = require('fs');
const path = require('path');

const CONFIG_PATH = path.join(process.env.HOME, '.openclaw', 'openclaw.json');
const LOG_PATH = '/tmp/openclaw-watchdog.log';

// v2026.3.2 废弃的字段
const DEPRECATED_GATEWAY_KEYS = ['elevated', 'allowNetwork', 'allowFileSystem', 'backgroundExec'];

function log(msg) {
  const line = `[${new Date().toISOString()}] ${msg}\n`;
  fs.appendFileSync(LOG_PATH, line);
  process.stdout.write(line);
}

function fixConfig() {
  let raw;
  try {
    raw = fs.readFileSync(CONFIG_PATH, 'utf8');
  } catch (e) {
    return; // 文件不存在或读取失败，忽略
  }

  let config;
  try {
    config = JSON.parse(raw);
  } catch (e) {
    log(`JSON parse error (skipping fix): ${e.message}`);
    return;
  }

  let changed = false;

  // 删除顶级 features
  if ('features' in config) {
    delete config.features;
    changed = true;
    log('Removed deprecated key: features');
  }

  // 删除 gateway 下的废弃字段
  if (config.gateway && typeof config.gateway === 'object') {
    for (const key of DEPRECATED_GATEWAY_KEYS) {
      if (key in config.gateway) {
        delete config.gateway[key];
        changed = true;
        log(`Removed deprecated key: gateway.${key}`);
      }
    }
  }

  if (!changed) return;

  // 写回（atomic: 先写临时文件再 rename）
  const tmp = CONFIG_PATH + '.watchdog.tmp';
  try {
    fs.writeFileSync(tmp, JSON.stringify(config, null, 2), 'utf8');
    fs.renameSync(tmp, CONFIG_PATH);
    log('Config fixed and saved.');
  } catch (e) {
    log(`Failed to write fixed config: ${e.message}`);
    try { fs.unlinkSync(tmp); } catch (_) {}
  }
}

log(`Watchdog started. Monitoring: ${CONFIG_PATH}`);

// 启动时先检查一次
fixConfig();

// 监控文件变化
let debounceTimer = null;
fs.watch(CONFIG_PATH, (eventType) => {
  if (eventType !== 'change') return;
  // 防抖：300ms 内多次变化只处理一次
  clearTimeout(debounceTimer);
  debounceTimer = setTimeout(() => {
    log(`Config changed (${eventType}), checking...`);
    fixConfig();
  }, 300);
});

// 每 5 分钟兜底检查一次（应对 fs.watch 丢事件的情况）
setInterval(fixConfig, 5 * 60 * 1000);

log('Watchdog running. Press Ctrl+C to stop.');
