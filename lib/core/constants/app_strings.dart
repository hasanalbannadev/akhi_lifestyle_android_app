/// All status labels in one place. Change the text here to translate the app.
class AppStrings {
  static const orderStatus = <String, String>{
    'pending': 'Pending',
    'confirmed': 'Confirmed',
    'processing': 'Processing',
    'shipped': 'Shipped',
    'delivered': 'Delivered',
    'cancelled': 'Cancelled',
    'returned': 'Returned',
  };

  /// Order tracking steps (in order).
  static const orderSteps = ['pending', 'confirmed', 'processing', 'shipped', 'delivered'];

  static const orderStepLabel = <String, String>{
    'pending': 'Placed',
    'confirmed': 'Confirmed',
    'processing': 'Packed',
    'shipped': 'Shipped',
    'delivered': 'Delivered',
  };

  static const orderStepDesc = <String, String>{
    'pending': 'We received your order',
    'confirmed': 'Your order is confirmed',
    'processing': 'Your items are being packed',
    'shipped': 'Handed over to the courier',
    'delivered': 'Delivered successfully',
    'cancelled': 'This order was cancelled',
    'returned': 'Items were returned',
  };

  static const paymentStatus = <String, String>{
    'unpaid': 'Unpaid',
    'pending_verification': 'Verifying',
    'paid': 'Paid',
    'failed': 'Failed',
    'refunded': 'Refunded',
  };

  static const returnStatus = <String, String>{
    'requested': 'Requested',
    'approved': 'Approved',
    'pickup': 'Pickup in progress',
    'received': 'Return received',
    'rejected': 'Rejected',
    'refunded': 'Refund completed',
  };

  static const returnSteps = ['requested', 'approved', 'pickup', 'received', 'refunded'];

  static const sortOptions = <String, String>{
    'new': 'Newest',
    'price_asc': 'Price: Low to High',
    'price_desc': 'Price: High to Low',
  };

  static const priceRanges = <String, List<int?>>{
    '৳0 - ৳1,000': [0, 1000],
    '৳1,001 - ৳2,000': [1001, 2000],
    '৳2,001 - ৳3,000': [2001, 3000],
    '৳3,001+': [3001, null],
  };

  static String payLabel(String method, String? label) {
    if (method == 'cod') return 'Cash on Delivery';
    if (method == 'sslcommerz') return 'SSLCommerz';
    if (label != null && label.isNotEmpty) return label;
    if (method == 'manual_bkash') return 'bKash';
    if (method == 'manual_nagad') return 'Nagad';
    return method;
  }
}
