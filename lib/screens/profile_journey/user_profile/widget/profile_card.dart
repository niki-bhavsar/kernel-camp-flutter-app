import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:kernel_camp/data/entity/model/contact.dart';
import 'package:kernel_camp/data/entity/model/expertise.dart';
import 'package:kernel_camp/extension/buid_context_extension.dart';
import 'package:kernel_camp/screens/profile_journey/user_profile/widget/fullscreen_image.dart';
import 'package:kernel_camp/theme/assets.dart';
import 'package:kernel_camp/util/intl_util.dart';
import 'package:kernel_camp/widget/circle_profile_avatar.dart';
import 'package:url_launcher/url_launcher.dart';

class ProfileView extends StatelessWidget {
  final Contact contact;
  final List<Expertise> expertise;

  const ProfileView({
    super.key,
    required this.contact,
    required this.expertise,
  });

  @override
  Widget build(BuildContext context) {
    return ListView(
      children: [
        _ProfileHeader(
          contact: contact,
        ),
        _ProfileContactInfo(
          contact: contact,
        ),
        if (_hasEmergenceInfo(contact))
          _ProfileEmergencyContactInfo(
            contact: contact,
          ),
        _ProfileCompanyInfo(
          contact: contact,
        ),
        if (expertise.isNotEmpty)
          _ProfileExpertise(
            expertise: expertise,
          ),
        const SizedBox(height: 96),
      ],
    );
  }

  bool _hasEmergenceInfo(Contact contact) =>
      (contact.emergencyName ?? "").isNotEmpty || (contact.emergencyPhone ?? "").isNotEmpty;
}

class _ProfileHeader extends StatelessWidget {
  final Contact contact;

  const _ProfileHeader({required this.contact});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => {
        showFullScreenImage(context, contact.image ?? ""),
      },
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            CircleProfileAvatar(
              imageUrl: contact.image ?? "",
              width: 76,
              height: 76,
            ),
            const SizedBox(width: 16),
            Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  contact.fullName(),
                  style: Theme.of(context)
                      .textTheme
                      .titleMedium
                      ?.copyWith(fontWeight: FontWeight.w600),
                ),
                Text(
                  contact.email ?? "",
                  style: Theme.of(context).textTheme.bodyMedium,
                ),
                Text(
                  "${contact.userRole ?? ""}\t|\t${contact.department ?? ""}",
                  style: Theme.of(context).textTheme.titleSmall?.copyWith(
                      fontWeight: FontWeight.w500, color: Theme.of(context).colorScheme.outline),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  void showFullScreenImage(BuildContext context, String imageUrl) {
    showGeneralDialog(
      context: context,
      barrierLabel: "ImageDialog",
      barrierDismissible: true,
      barrierColor: Colors.black.withOpacity(0.5),
      transitionDuration: const Duration(milliseconds: 300),
      pageBuilder: (context, anim1, anim2) {
        return const Center(); // Empty widget required for pageBuilder
      },
      transitionBuilder: (context, anim1, anim2, child) {
        return Transform.scale(
          scale: anim1.value,
          child: Opacity(
            opacity: anim1.value,
            child: FullscreenImage(imageUrl: imageUrl),
          ),
        );
      },
    );
  }
}

class _ProfileContactInfo extends StatelessWidget {
  final Contact contact;

  const _ProfileContactInfo({required this.contact});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'profileJourney_profileScreen_contactInfo'.tr(),
              style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold),
            ),
            _ProfileListTile(
              title: 'profileJourney_profileScreen_mobile'.tr(),
              subtitle: contact.phone ?? "",
              icon: Assets.icCall,
              onTap: () {
                _makePhoneCall(contact.phone ?? "");
              },
            ),
            _ProfileListTile(
              title: 'profileJourney_profileScreen_email'.tr(),
              subtitle: contact.email ?? "",
              icon: Assets.icMail,
              onTap: () {
                _sendEmail(contact.email ?? "");
              },
            )
          ],
        ),
      ),
    );
  }
}

class _ProfileEmergencyContactInfo extends StatelessWidget {
  final Contact contact;

  const _ProfileEmergencyContactInfo({required this.contact});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'profileJourney_profileScreen_emergencyInfo'.tr(),
              style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold),
            ),
            if ((contact.emergencyName ?? "").isNotEmpty)
              _ProfileListTile(
                title: 'profileJourney_profileScreen_name'.tr(),
                subtitle: contact.emergencyName ?? "",
                icon: Assets.icPerson,
              ),
            if ((contact.emergencyRelation ?? "").isNotEmpty)
              _ProfileListTile(
                title: 'profileJourney_profileScreen_relation'.tr(),
                subtitle: contact.emergencyRelation ?? "",
                icon: Assets.icDiversity1,
              ),
            if ((contact.emergencyPhone ?? "").isNotEmpty)
              _ProfileListTile(
                title: 'profileJourney_profileScreen_phoneNumber'.tr(),
                subtitle: contact.emergencyPhone ?? "",
                icon: Assets.icCall,
                onTap: () {
                  _makePhoneCall(contact.phone ?? "");
                },
              ),
          ],
        ),
      ),
    );
  }
}

class _ProfileCompanyInfo extends StatelessWidget {
  final Contact contact;

  const _ProfileCompanyInfo({required this.contact});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'profileJourney_profileScreen_aboutInfo'.tr(),
              style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold),
            ),
            if (contact.birthDate != null)
              _ProfileListTile(
                title: 'profileJourney_profileScreen_sinceOnEarth'.tr(),
                subtitle: IntlUtil.formatBirthDate(contact.birthDate) ?? "",
                icon: Assets.icCake,
              ),
            if (contact.hireDate != null)
              _ProfileListTile(
                title: 'profileJourney_profileScreen_sinceAtKernel'.tr(),
                subtitle: IntlUtil.formatWorkAnniversary(contact.hireDate) ?? "",
                icon: Assets.icEvent,
              ),
            _ProfileListTile(
              title: 'profileJourney_profileScreen_workLocation'.tr(),
              subtitle: contact.officeName ?? "",
              icon: Assets.icDomain,
            ),
          ],
        ),
      ),
    );
  }
}

class _ProfileExpertise extends StatelessWidget {
  final List<Expertise> expertise;

  const _ProfileExpertise({required this.expertise});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'profileJourney_profileScreen_skills'.tr(),
              style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            Wrap(
              spacing: 8,
              children: expertise.map((e) {
                return ActionChip(
                  onPressed: () {
                    _searchSkills(e.expertiseTitle);
                  },
                  avatar: CircleAvatar(
                    backgroundColor: _chipBackgroundColor(e.expertiseLevel),
                  ),
                  label: Text(
                    e.expertiseTitle.trim(),
                    style: Theme.of(context).textTheme.labelMedium,
                  ),
                );
              }).toList(),
            ),
            const SizedBox(height: 16),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                SizedBox(
                  width: 18,
                  height: 18,
                  child: CircleAvatar(
                    backgroundColor: _chipBackgroundColor(3),
                  ),
                ),
                const SizedBox(width: 8),
                Text(
                  'profileJourney_profileScreen_expert'.tr(),
                  style: Theme.of(context).textTheme.labelMedium,
                ),
                const SizedBox(width: 16),
                SizedBox(
                  width: 18,
                  height: 18,
                  child: CircleAvatar(
                    backgroundColor: _chipBackgroundColor(2),
                  ),
                ),
                const SizedBox(width: 8),
                Text(
                  'profileJourney_profileScreen_novice'.tr(),
                  style: Theme.of(context).textTheme.labelMedium,
                ),
                const SizedBox(width: 16),
                SizedBox(
                  width: 18,
                  height: 18,
                  child: CircleAvatar(
                    backgroundColor: _chipBackgroundColor(1),
                  ),
                ),
                const SizedBox(width: 8),
                Text(
                  'profileJourney_profileScreen_learning'.tr(),
                  style: Theme.of(context).textTheme.labelMedium,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Color _chipBackgroundColor(int expertiseLevel) {
    switch (expertiseLevel) {
      case 1:
        return const Color(0xFFA0CFCD);
      case 2:
        return const Color(0xFFAED18D);
      default:
        return const Color(0xFF689F38);
    }
  }
}

class _ProfileListTile extends StatelessWidget {
  final String title;
  final String subtitle;
  final String icon;
  final VoidCallback? onTap;

  const _ProfileListTile({
    required this.title,
    required this.subtitle,
    required this.icon,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      onTap: onTap,
      contentPadding: EdgeInsets.zero,
      leading: CircleAvatar(
        backgroundColor: Theme.of(context).colorScheme.primaryContainer,
        child: SvgPicture.asset(
          icon,
          width: 24,
          height: 24,
          colorFilter: ColorFilter.mode(
            Theme.of(context).colorScheme.onSurface,
            BlendMode.srcIn,
          ),
        ),
      ),
      title: Text(
        title,
        style: Theme.of(context).textTheme.bodySmall,
      ),
      subtitle: Text(
        subtitle,
        style: Theme.of(context).textTheme.titleSmall,
      ),
      onLongPress: () {
        Clipboard.setData(ClipboardData(text: subtitle));
        context.showSnackBar('profileJourney_profileScreen_copyText'.tr());
      },
    );
  }
}

Future<void> _makePhoneCall(String phoneNumber) async {
  final Uri launchUri = Uri(
    scheme: 'tel',
    path: phoneNumber,
  );
  await launchUrl(launchUri);
}

Future<void> _sendEmail(String email) async {
  final Uri launchUri = Uri(
    scheme: 'mailto',
    path: email,
  );
  await launchUrl(launchUri);
}

Future<void> _searchSkills(String skill) async {
  final Uri launchUri = Uri.parse('https://www.google.com/search?q=$skill');
  await launchUrl(launchUri);
}
