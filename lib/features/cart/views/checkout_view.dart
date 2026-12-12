import 'package:material_ui/material_ui.dart';
import 'package:silver_force/core/constants/app_colors.dart';
import 'package:silver_force/core/constants/app_layout.dart';
import 'package:silver_force/core/constants/app_strings.dart';
import 'package:silver_force/core/utils/validators.dart';
import 'package:silver_force/core/widgets/price_text.dart';
import 'package:silver_force/features/cart/views/order_success_view.dart';
import 'package:silver_force/features/store/store_scope.dart';

class CheckoutView extends StatefulWidget {
  const CheckoutView({super.key});

  @override
  State<CheckoutView> createState() => _CheckoutViewState();
}

class _CheckoutViewState extends State<CheckoutView> {
  final _formKey = GlobalKey<FormState>();
  final _name = TextEditingController();
  final _phone = TextEditingController();
  final _city = TextEditingController();

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_name.text.isEmpty) _name.text = StoreScope.of(context).name ?? '';
  }

  @override
  void dispose() {
    _name.dispose();
    _phone.dispose();
    _city.dispose();
    super.dispose();
  }

  void _confirm() {
    if (!_formKey.currentState!.validate()) return;
    final store = StoreScope.of(context);
    if (store.cartCount == 0) return;

    final order = store.placeOrder(
      customerName: _name.text,
      phone: Validators.latinDigits(_phone.text.trim()),
      city: _city.text,
    );
    Navigator.pushReplacement(
      context,
      MaterialPageRoute<void>(builder: (_) => OrderSuccessView(order: order)),
    );
  }

  @override
  Widget build(BuildContext context) {
    final total = StoreScope.of(context).cartTotal;

    return Scaffold(
      appBar: AppBar(title: const Text(AppStrings.checkout)),
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(AppSpacing.lg),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 480),
              child: Form(
                key: _formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    TextFormField(
                      controller: _name,
                      textInputAction: TextInputAction.next,
                      decoration: const InputDecoration(
                        hintText: AppStrings.name,
                      ),
                      validator: Validators.name,
                    ),
                    const SizedBox(height: AppSpacing.lg),
                    TextFormField(
                      controller: _phone,
                      keyboardType: TextInputType.phone,
                      textInputAction: TextInputAction.next,
                      decoration: const InputDecoration(
                        hintText: AppStrings.phone,
                      ),
                      validator: Validators.phone,
                    ),
                    const SizedBox(height: AppSpacing.lg),
                    TextFormField(
                      controller: _city,
                      decoration: const InputDecoration(
                        hintText: AppStrings.city,
                      ),
                      validator: Validators.city,
                      onFieldSubmitted: (_) => _confirm(),
                    ),
                    const SizedBox(height: AppSpacing.lg),
                    const ListTile(
                      tileColor: AppColors.surfaceHigh,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.all(Radius.circular(14)),
                      ),
                      contentPadding: EdgeInsets.symmetric(
                        horizontal: AppSpacing.lg,
                      ),
                      leading: Icon(
                        Icons.payments_outlined,
                        color: AppColors.accent,
                      ),
                      title: Text(AppStrings.cashOnDelivery),
                      trailing: Icon(
                        Icons.check_circle,
                        color: AppColors.accent,
                      ),
                    ),
                    const SizedBox(height: AppSpacing.xl),
                    Row(
                      children: [
                        const Text(AppStrings.total),
                        const Spacer(),
                        PriceText(
                          total,
                          style: const TextStyle(
                            fontSize: 26,
                            fontWeight: FontWeight.w900,
                            color: AppColors.accent,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: AppSpacing.lg),
                    ElevatedButton(
                      onPressed: _confirm,
                      child: const Text(AppStrings.confirmOrder),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
