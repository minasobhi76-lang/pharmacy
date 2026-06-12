/**
 * @description: Utility Service for common functions
 * @author: Pharmacy Team
 * @date: 2026-06-12
 */
public class UtilityService {

    /**
     * @description: Generate unique code with prefix
     * @param: prefix (e.g., "ORD", "INV")
     * @return: Unique code (e.g., ORD-202606121500)
     */
    public static String generateUniqueCode(String prefix) {
        String timestamp = String.valueOf(System.currentTimeMillis()).right(12);
        return prefix + '-' + timestamp;
    }

    /**
     * @description: Calculate tax on amount
     * @param: amount, tax rate
     * @return: Tax amount
     */
    public static Decimal calculateTax(Decimal amount, Decimal taxRate) {
        if (amount == null || taxRate == null) return 0;
        return (amount * taxRate) / 100;
    }

    /**
     * @description: Format currency
     * @param: amount
     * @return: Formatted string
     */
    public static String formatCurrency(Decimal amount) {
        if (amount == null) return 'SAR 0.00';
        return 'SAR ' + String.format('{0,number,0.00}', new List<Object>{amount});
    }

    /**
     * @description: Convert DateTime to user-friendly format
     * @param: dateTime
     * @return: Formatted date string
     */
    public static String formatDateTime(DateTime dt) {
        if (dt == null) return '';
        return dt.format('yyyy-MM-dd HH:mm:ss');
    }

    /**
     * @description: Validate email format
     * @param: email
     * @return: true if valid, false otherwise
     */
    public static Boolean isValidEmail(String email) {
        if (String.isBlank(email)) return false;
        
        String emailRegex = '^[a-zA-Z0-9._%-]+@[a-zA-Z0-9.-]+\\.[a-zA-Z]{2,4}$';
        return Pattern.matches(emailRegex, email);
    }

    /**
     * @description: Validate phone number format
     * @param: phone
     * @return: true if valid, false otherwise
     */
    public static Boolean isValidPhone(String phone) {
        if (String.isBlank(phone)) return false;
        
        // Saudi phone format: +966XXXXXXXXX or 05XXXXXXXXX
        String phoneRegex = '^(\\+966|0)[5-9]\\d{8}$';
        return Pattern.matches(phoneRegex, phone);
    }

    /**
     * @description: Get config value
     * @param: config key
     * @return: Config value
     */
    public static String getConfigValue(String configKey) {
        List<GCP_Config__c> configs = [
            SELECT GCP_Value__c
            FROM GCP_Config__c
            WHERE GCP_Key__c = :configKey
            LIMIT 1
        ];
        
        return configs.isEmpty() ? '' : configs[0].GCP_Value__c;
    }

    /**
     * @description: Log error
     * @param: error message, additional details
     * @return: None
     */
    public static void logError(String errorMessage, String details) {
        System.debug('ERROR: ' + errorMessage);
        System.debug('DETAILS: ' + details);
        // TODO: Create error log record in database
    }
}
