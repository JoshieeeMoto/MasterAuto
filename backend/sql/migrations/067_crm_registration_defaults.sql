-- Add CRM registration defaults configuration settings
INSERT INTO configuration_settings (category, "key", value, description, data_type, is_editable) VALUES
('crm', 'default_customer_type', 'Retail', 'Default classification selected in "Add Customer" form.', 'string', TRUE),
('crm', 'default_lead_source', 'Walk-in', 'Default source selected in "Add Customer" form.', 'string', TRUE),
('crm', 'default_preferred_contact', 'Call', 'Default preferred contact method selected in "Add Customer" form.', 'string', TRUE)
ON CONFLICT (category, "key") DO UPDATE SET
  value = EXCLUDED.value,
  description = EXCLUDED.description,
  data_type = EXCLUDED.data_type;
