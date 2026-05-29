// lib/screens/checkout/checkout_screen.dart
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../constants/app_constants.dart';
import '../../providers/app_provider.dart';

class CheckoutScreen extends StatefulWidget {
  const CheckoutScreen({super.key});

  @override
  State<CheckoutScreen> createState() => _CheckoutScreenState();
}

class _CheckoutScreenState extends State<CheckoutScreen> {
  final _formKey = GlobalKey<FormState>();
  int _currentStep = 0; // 0 = Shipping, 1 = Payment
  bool _isLoading = false;

  // Shipping controllers
  final _nameCtrl = TextEditingController(text: 'Mohamed Hamthan');
  final _emailCtrl = TextEditingController(text: 'hamthan@gmail.com');
  final _phoneCtrl = TextEditingController();
  final _addressCtrl = TextEditingController();
  final _cityCtrl = TextEditingController();
  final _zipCtrl = TextEditingController();
  final _countryCtrl = TextEditingController(text: 'Sri Lanka');

  // Payment
  int _selectedPayment = 0;
  final List<Map<String, dynamic>> _paymentMethods = [
    {'label': 'Credit / Debit Card', 'icon': Icons.credit_card},
    {'label': 'PayPal', 'icon': Icons.account_balance_wallet_outlined},
    {'label': 'Cash on Delivery', 'icon': Icons.local_shipping_outlined},
  ];

  // Card controllers
  final _cardNumCtrl = TextEditingController();
  final _cardNameCtrl = TextEditingController();
  final _cardExpCtrl = TextEditingController();
  final _cardCvvCtrl = TextEditingController();

  @override
  void dispose() {
    _nameCtrl.dispose();
    _emailCtrl.dispose();
    _phoneCtrl.dispose();
    _addressCtrl.dispose();
    _cityCtrl.dispose();
    _zipCtrl.dispose();
    _countryCtrl.dispose();
    _cardNumCtrl.dispose();
    _cardNameCtrl.dispose();
    _cardExpCtrl.dispose();
    _cardCvvCtrl.dispose();
    super.dispose();
  }

  void _placeOrder(AppProvider provider) async {
    if (!provider.isLoggedIn) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please sign in before placing an order.'),
          backgroundColor: AppColors.error,
        ),
      );
      Navigator.pushNamed(context, '/auth');
      return;
    }

    if (provider.cartItems.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Your cart is empty. Add items before placing an order.'),
          backgroundColor: AppColors.error,
        ),
      );
      return;
    }

    if (!_formKey.currentState!.validate()) {
      return;
    }

    setState(() => _isLoading = true);
    final orderId = await provider.placeOrder(
      name: _nameCtrl.text,
      email: _emailCtrl.text,
      phone: _phoneCtrl.text,
      address: _addressCtrl.text,
      city: _cityCtrl.text,
      zip: _zipCtrl.text,
      country: _countryCtrl.text,
      paymentMethod: _paymentMethods[_selectedPayment]['label'] as String,
    );
    setState(() => _isLoading = false);

    if (!mounted) return;

    if (orderId != null) {
      Navigator.pushReplacementNamed(
        context,
        '/order-success',
        arguments: orderId,
      );
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Failed to place order. Please try again.'),
          backgroundColor: AppColors.error,
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<AppProvider>(
      builder: (context, provider, _) {
        if (!provider.isLoggedIn) {
          return Scaffold(
            backgroundColor: AppColors.background,
            appBar: AppBar(
              backgroundColor: AppColors.white,
              elevation: 0,
              leading: IconButton(
                icon: const Icon(Icons.arrow_back_ios_new,
                    size: 18, color: AppColors.textPrimary),
                onPressed: () => Navigator.pop(context),
              ),
              title: const Text(
                'Checkout',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w700,
                  color: AppColors.textPrimary,
                ),
              ),
            ),
            body: Center(
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Icon(Icons.lock_outline,
                        size: 80, color: AppColors.primary),
                    const SizedBox(height: 20),
                    const Text(
                      'Please sign in to complete your order.',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                        color: AppColors.textPrimary,
                      ),
                    ),
                    const SizedBox(height: 12),
                    const Text(
                      'Orders can only be placed by authenticated users.',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 14,
                        color: AppColors.textSecondary,
                      ),
                    ),
                    const SizedBox(height: 24),
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                        onPressed: () => Navigator.pushNamed(context, '/auth'),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppColors.primary,
                          padding: const EdgeInsets.symmetric(vertical: 16),
                          shape: RoundedRectangleBorder(
                            borderRadius:
                                BorderRadius.circular(AppSizes.radiusS),
                          ),
                        ),
                        child: const Text(
                          'Sign In',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 15,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          );
        }

        return Scaffold(
          backgroundColor: AppColors.background,
          appBar: AppBar(
            backgroundColor: AppColors.white,
            elevation: 0,
            leading: IconButton(
              icon: const Icon(Icons.arrow_back_ios_new,
                  size: 18, color: AppColors.textPrimary),
              onPressed: () => Navigator.pop(context),
            ),
            title: const Text(
              'Checkout',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w700,
                color: AppColors.textPrimary,
              ),
            ),
          ),
          body: Form(
            key: _formKey,
            child: ListView(
              padding: const EdgeInsets.all(16),
              children: [
                // Step indicator
                _StepIndicator(currentStep: _currentStep),
                const SizedBox(height: 20),

                // Content based on step
                if (_currentStep == 0) ...[
                  const _SectionTitle('Shipping Details'),
                  const SizedBox(height: 12),
                  _ShippingForm(
                    nameCtrl: _nameCtrl,
                    emailCtrl: _emailCtrl,
                    phoneCtrl: _phoneCtrl,
                    addressCtrl: _addressCtrl,
                    cityCtrl: _cityCtrl,
                    zipCtrl: _zipCtrl,
                    countryCtrl: _countryCtrl,
                  ),
                  const SizedBox(height: 20),
                  _PrimaryBtn(
                    label: 'Continue to Payment',
                    onTap: () {
                      if (_formKey.currentState!.validate()) {
                        setState(() => _currentStep = 1);
                      }
                    },
                  ),
                ] else ...[
                  const _SectionTitle('Payment Method'),
                  const SizedBox(height: 12),

                  // Payment options
                  ...List.generate(_paymentMethods.length, (i) {
                    final method = _paymentMethods[i];
                    return GestureDetector(
                      onTap: () => setState(() => _selectedPayment = i),
                      child: AnimatedContainer(
                        duration: const Duration(milliseconds: 150),
                        margin: const EdgeInsets.only(bottom: 10),
                        padding: const EdgeInsets.all(14),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(AppSizes.radiusM),
                          border: Border.all(
                            color: _selectedPayment == i
                                ? AppColors.primary
                                : AppColors.divider,
                            width: _selectedPayment == i ? 2 : 1,
                          ),
                        ),
                        child: Row(
                          children: [
                            Icon(method['icon'] as IconData,
                                color: _selectedPayment == i
                                    ? AppColors.primary
                                    : AppColors.textSecondary),
                            const SizedBox(width: 12),
                            Text(
                              method['label'] as String,
                              style: TextStyle(
                                fontSize: 14,
                                fontWeight: FontWeight.w600,
                                color: _selectedPayment == i
                                    ? AppColors.primary
                                    : AppColors.textPrimary,
                              ),
                            ),
                            const Spacer(),
                            Container(
                              width: 20,
                              height: 20,
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                border: Border.all(
                                  color: _selectedPayment == i
                                      ? AppColors.primary
                                      : AppColors.divider,
                                  width: 2,
                                ),
                              ),
                              child: _selectedPayment == i
                                  ? const Center(
                                      child: CircleAvatar(
                                        radius: 5,
                                        backgroundColor: AppColors.primary,
                                      ),
                                    )
                                  : null,
                            ),
                          ],
                        ),
                      ),
                    );
                  }),

                  // Card form if card selected
                  if (_selectedPayment == 0) ...[
                    const SizedBox(height: 8),
                    _CardForm(
                      numCtrl: _cardNumCtrl,
                      nameCtrl: _cardNameCtrl,
                      expCtrl: _cardExpCtrl,
                      cvvCtrl: _cardCvvCtrl,
                    ),
                  ],

                  const SizedBox(height: 20),

                  // Order summary
                  const _SectionTitle('Order Summary'),
                  const SizedBox(height: 10),
                  _OrderSummaryCard(provider: provider),

                  const SizedBox(height: 20),

                  Row(
                    children: [
                      Expanded(
                        child: OutlinedButton(
                          onPressed: () => setState(() => _currentStep = 0),
                          style: OutlinedButton.styleFrom(
                            padding: const EdgeInsets.symmetric(vertical: 14),
                            side: const BorderSide(color: AppColors.divider),
                            shape: RoundedRectangleBorder(
                              borderRadius:
                                  BorderRadius.circular(AppSizes.radiusS),
                            ),
                          ),
                          child: const Text(
                            '← Back',
                            style: TextStyle(
                              color: AppColors.textSecondary,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        flex: 2,
                        child: _PrimaryBtn(
                          label: 'Place Order',
                          onTap: () => _placeOrder(provider),
                          isLoading: _isLoading,
                        ),
                      ),
                    ],
                  ),
                ],

                const SizedBox(height: 32),
              ],
            ),
          ),
        );
      },
    );
  }
}

// ─── Step Indicator ───────────────────────────────────────────────────────────
class _StepIndicator extends StatelessWidget {
  final int currentStep;
  const _StepIndicator({required this.currentStep});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        _Step(
            number: 1,
            label: 'Shipping',
            active: currentStep >= 0,
            done: currentStep > 0),
        Expanded(
          child: Container(
            height: 2,
            color: currentStep > 0 ? AppColors.primary : AppColors.divider,
          ),
        ),
        _Step(
            number: 2, label: 'Payment', active: currentStep >= 1, done: false),
      ],
    );
  }
}

class _Step extends StatelessWidget {
  final int number;
  final String label;
  final bool active;
  final bool done;
  const _Step(
      {required this.number,
      required this.label,
      required this.active,
      required this.done});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          width: 32,
          height: 32,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: active ? AppColors.primary : AppColors.cardBg,
            border: Border.all(
              color: active ? AppColors.primary : AppColors.divider,
            ),
          ),
          child: Center(
            child: done
                ? const Icon(Icons.check, size: 16, color: Colors.white)
                : Text(
                    '$number',
                    style: TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w700,
                      color: active ? Colors.white : AppColors.textHint,
                    ),
                  ),
          ),
        ),
        const SizedBox(height: 4),
        Text(
          label,
          style: TextStyle(
            fontSize: 11,
            fontWeight: FontWeight.w500,
            color: active ? AppColors.primary : AppColors.textHint,
          ),
        ),
      ],
    );
  }
}

// ─── Shipping Form ────────────────────────────────────────────────────────────
class _ShippingForm extends StatelessWidget {
  final TextEditingController nameCtrl,
      emailCtrl,
      phoneCtrl,
      addressCtrl,
      cityCtrl,
      zipCtrl,
      countryCtrl;

  const _ShippingForm({
    required this.nameCtrl,
    required this.emailCtrl,
    required this.phoneCtrl,
    required this.addressCtrl,
    required this.cityCtrl,
    required this.zipCtrl,
    required this.countryCtrl,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(AppSizes.radiusM),
      ),
      padding: const EdgeInsets.all(16),
      child: Column(
        children: [
          _CheckoutField(
              ctrl: nameCtrl,
              label: 'Full Name',
              validator: (v) => v!.isEmpty ? 'Required' : null),
          _CheckoutField(
              ctrl: emailCtrl,
              label: 'Email',
              keyboardType: TextInputType.emailAddress,
              validator: (v) =>
                  v!.contains('@') ? null : 'Valid email required'),
          _CheckoutField(
              ctrl: phoneCtrl,
              label: 'Phone Number',
              keyboardType: TextInputType.phone,
              validator: (v) => v!.isEmpty ? 'Required' : null),
          _CheckoutField(
              ctrl: addressCtrl,
              label: 'Address',
              validator: (v) => v!.isEmpty ? 'Required' : null),
          Row(
            children: [
              Expanded(
                child: _CheckoutField(
                    ctrl: cityCtrl,
                    label: 'City',
                    validator: (v) => v!.isEmpty ? 'Required' : null),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: _CheckoutField(
                    ctrl: zipCtrl,
                    label: 'ZIP Code',
                    keyboardType: TextInputType.number,
                    validator: (v) => v!.isEmpty ? 'Required' : null),
              ),
            ],
          ),
          _CheckoutField(
              ctrl: countryCtrl,
              label: 'Country',
              validator: (v) => v!.isEmpty ? 'Required' : null),
        ],
      ),
    );
  }
}

// ─── Card Form ────────────────────────────────────────────────────────────────
class _CardForm extends StatelessWidget {
  final TextEditingController numCtrl, nameCtrl, expCtrl, cvvCtrl;

  const _CardForm(
      {required this.numCtrl,
      required this.nameCtrl,
      required this.expCtrl,
      required this.cvvCtrl});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(AppSizes.radiusM),
      ),
      padding: const EdgeInsets.all(16),
      child: Column(
        children: [
          _CheckoutField(
              ctrl: numCtrl,
              label: 'Card Number',
              hint: '1234 5678 9012 3456',
              keyboardType: TextInputType.number,
              validator: (v) => v!.isEmpty ? 'Required' : null),
          _CheckoutField(
              ctrl: nameCtrl,
              label: 'Cardholder Name',
              validator: (v) => v!.isEmpty ? 'Required' : null),
          Row(
            children: [
              Expanded(
                child: _CheckoutField(
                    ctrl: expCtrl,
                    label: 'Expiry',
                    hint: 'MM/YY',
                    validator: (v) => v!.isEmpty ? 'Required' : null),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: _CheckoutField(
                    ctrl: cvvCtrl,
                    label: 'CVV',
                    hint: '123',
                    keyboardType: TextInputType.number,
                    validator: (v) => v!.isEmpty ? 'Required' : null),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _CheckoutField extends StatelessWidget {
  final TextEditingController ctrl;
  final String label;
  final String? hint;
  final TextInputType? keyboardType;
  final String? Function(String?)? validator;

  const _CheckoutField({
    required this.ctrl,
    required this.label,
    this.hint,
    this.keyboardType,
    this.validator,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: const TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w600,
              color: AppColors.textPrimary,
            ),
          ),
          const SizedBox(height: 4),
          TextFormField(
            controller: ctrl,
            keyboardType: keyboardType,
            validator: validator,
            style: const TextStyle(fontSize: 14, color: AppColors.textPrimary),
            decoration: InputDecoration(
              hintText: hint ?? 'Enter $label',
              hintStyle:
                  const TextStyle(color: AppColors.textHint, fontSize: 13),
              filled: true,
              fillColor: AppColors.cardBg,
              contentPadding:
                  const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(AppSizes.radiusS),
                borderSide: BorderSide.none,
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(AppSizes.radiusS),
                borderSide: BorderSide.none,
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(AppSizes.radiusS),
                borderSide:
                    const BorderSide(color: AppColors.primary, width: 1.5),
              ),
              errorBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(AppSizes.radiusS),
                borderSide: const BorderSide(color: AppColors.error, width: 1),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _OrderSummaryCard extends StatelessWidget {
  final AppProvider provider;
  const _OrderSummaryCard({required this.provider});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(AppSizes.radiusM),
      ),
      padding: const EdgeInsets.all(16),
      child: Column(
        children: [
          ...provider.cartItems.map((item) => Padding(
                padding: const EdgeInsets.only(bottom: 8),
                child: Row(
                  children: [
                    Expanded(
                      child: Text(
                        '${item.product.name} (${item.selectedSize}) x${item.quantity}',
                        style: const TextStyle(
                            fontSize: 12, color: AppColors.textSecondary),
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    Text(
                      '\$${item.totalPrice.toStringAsFixed(2)}',
                      style: const TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              )),
          const Divider(),
          _Row('Subtotal', '\$${provider.cartSubtotal.toStringAsFixed(2)}'),
          _Row(
            'Shipping',
            provider.shippingFee == 0
                ? 'FREE'
                : '\$${provider.shippingFee.toStringAsFixed(2)}',
          ),
          const Divider(),
          _Row('Total', '\$${provider.cartTotal.toStringAsFixed(2)}',
              bold: true),
        ],
      ),
    );
  }
}

class _Row extends StatelessWidget {
  final String label;
  final String value;
  final bool bold;
  const _Row(this.label, this.value, {this.bold = false});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label,
              style: TextStyle(
                  fontSize: bold ? 14 : 12,
                  fontWeight: bold ? FontWeight.w700 : FontWeight.w400,
                  color: AppColors.textPrimary)),
          Text(value,
              style: TextStyle(
                  fontSize: bold ? 15 : 13,
                  fontWeight: bold ? FontWeight.w800 : FontWeight.w500,
                  color: AppColors.textPrimary)),
        ],
      ),
    );
  }
}

class _SectionTitle extends StatelessWidget {
  final String title;
  const _SectionTitle(this.title);

  @override
  Widget build(BuildContext context) {
    return Text(
      title,
      style: const TextStyle(
        fontSize: 16,
        fontWeight: FontWeight.w700,
        color: AppColors.textPrimary,
      ),
    );
  }
}

class _PrimaryBtn extends StatelessWidget {
  final String label;
  final VoidCallback onTap;
  final bool isLoading;
  const _PrimaryBtn({
    required this.label,
    required this.onTap,
    this.isLoading = false,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: ElevatedButton(
        onPressed: isLoading ? null : onTap,
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.primary,
          padding: const EdgeInsets.symmetric(vertical: 16),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppSizes.radiusS),
          ),
        ),
        child: isLoading
            ? const SizedBox(
                width: 20,
                height: 20,
                child: CircularProgressIndicator(
                  color: Colors.white,
                  strokeWidth: 2,
                ),
              )
            : Text(
                label,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 15,
                  fontWeight: FontWeight.w700,
                ),
              ),
      ),
    );
  }
}
