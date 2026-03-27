-- Remove default_addresses from CRM configuration
DELETE FROM configuration_settings WHERE category = 'crm' AND "key" = 'default_addresses';
