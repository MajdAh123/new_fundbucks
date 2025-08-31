import 'package:app/app/data/models/referral_models.dart';
import 'package:app/app/modules/marketing/providers/marketing_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:share_plus/share_plus.dart';

class MarketingController extends GetxController {
 MarketingController({required this.marketingProvider});
   final MarketingProvider marketingProvider;
  final ScrollController scrollController = ScrollController();

  RxBool isLoading = false.obs;
  void setIsLoading(bool val) => isLoading.value = val;
  bool getIsLoading() => isLoading.value;

  void shareMyCode() {
// Share.share("MAJD750");
    Share.share(
        "🎉 Join me on FundBucks ! Use my referral code **${getRefferal().referralCode}** when you sign up.\n\n📲 Download FundBucks now:\nAndroid: https://play.google.com/store/apps/details?id=com.fundbucks.app\niOS: https://apps.apple.com/app/id6449863528");
  }

  void copyMyCode(
    BuildContext context,
  ) {
    Clipboard.setData(ClipboardData(text: '${getRefferal().referralCode}'));
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Copied to clipboard!'.tr)),
    );
  }

  Rx<ReferralResponse>? referral =ReferralResponse().obs;
  void setReferral(ReferralResponse ref)=>referral!.value=ref;
  ReferralResponse getRefferal()=>referral!.value;
  Future<void> getReferral() async {
    setIsLoading(true);
   marketingProvider.getRefferal().then((value){

      if(value.statusCode==200){
       final ReferralResponse? _referralResponse = ReferralResponse.fromJson(value.body);
        if(_referralResponse != null){
         setReferral(_referralResponse);
       
        }
      }
  setIsLoading(false); 
      return;
    });
    
  }

  @override
  void onInit() {
    getReferral();
    // TODO: implement onInit
    super.onInit();
  }
}
