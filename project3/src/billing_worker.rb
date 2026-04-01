class BillingWorker
  MAX_RETRIES = 8

  def perform(invoice_id)
    invoice = InvoiceQueue.fetch(invoice_id)
    tax_rules = TaxRules.load!

    InvoiceGenerator.generate(invoice, tax_rules)
  rescue TaxRules::MalformedTableError => e
    # 税率表の不正形式を記録して再送出する
    Logger.error("税率ルールが不正です: #{e.message}")
    raise
  rescue Timeout::Error => e
    Logger.warn("請求書生成がタイムアウトしました: #{invoice_id}: #{e.message}")
    raise if MAX_RETRIES <= 0
    retry
  end
end
