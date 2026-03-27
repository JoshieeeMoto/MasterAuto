-- Add CRM configuration settings
INSERT INTO configuration_settings (category, "key", value, description, data_type, is_editable) VALUES
('crm', 'customer_types', '["Retail", "Dealer", "Corporate", "VIP"]', 'List of customer classifications used in CRM profiles.', 'json', TRUE),
('crm', 'lead_sources', '["Walk-in", "Facebook", "Referral", "Google", "Instagram", "TikTok", "Website", "Other"]', 'Sources where customers discover the business.', 'json', TRUE),
('crm', 'preferred_contacts', '["Call", "SMS", "Email", "WhatsApp", "Viber", "Telegram"]', 'Preferred communication channels for customers.', 'json', TRUE),
('crm', 'default_addresses', '["Metro Manila", "Makati City", "Taguig City", "Quezon City", "Pasig City", "Mandaluyong", "Parañaque", "Alabang", "Cavite", "Laguna", "Bulacan"]', 'Commonly used areas or cities for customer addresses.', 'json', TRUE)
ON CONFLICT (category, "key") DO UPDATE SET
  value = EXCLUDED.value,
  description = EXCLUDED.description,
  data_type = EXCLUDED.data_type;
