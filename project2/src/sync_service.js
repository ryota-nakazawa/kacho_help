const RETRYABLE_CODES = [408, 429, 500, 502, 503, 504];

// 再試行可能な HTTP ステータスコードを判定します。
export function shouldRetry(statusCode) {
  return RETRYABLE_CODES.includes(statusCode);
}

// 照合実行の集計結果を日本語ラベルで返します。
export function summarizeRun(stats) {
  return {
    処理件数: stats.processed,
    一致件数: stats.matched,
    不一致件数: stats.processed - stats.matched,
    一致率: `${Math.round((stats.matched / stats.processed) * 100)}%`,
  };
}
