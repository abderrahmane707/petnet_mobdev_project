import 'package:flutter/widgets.dart';
import 'package:petnet_mobdev_project/core/utils/message_codes.dart';
import 'package:petnet_mobdev_project/l10n/app_localizations.dart';

/// The message in the chosen language. Unknown or already translated text is
/// returned unchanged.
String translateMessage(BuildContext context, String message, {String? code}) {
  final l = AppLocalizations.of(context);
  if (l == null) return message;

  final limit = RegExp(r'^You reached (\d+) animals$').firstMatch(message);
  if (limit != null) return l.tr_limit(limit.group(1)!);
  const dup = 'You already have a pending request for ';
  if (message.startsWith(dup)) {
    return l.tr_pending_dup(message.substring(dup.length));
  }

  return switch (code ?? codeForMessage(message)) {
    'name' => l.tr_name,
    'name3' => l.tr_name3,
    'email' => l.tr_email,
    'email_bad' => l.tr_email_bad,
    'password' => l.tr_password,
    'phone' => l.tr_phone,
    'location' => l.tr_location,
    'generic' => l.tr_generic,
    'offline' => l.tr_offline,
    'signin' => l.tr_signin,
    'animal_name' => l.tr_animal_name,
    'age' => l.tr_age,
    'photo' => l.tr_photo,
    'posted' => l.tr_posted,
    'post_fail' => l.tr_post_fail,
    'not_found' => l.tr_not_found,
    'deleted' => l.tr_deleted,
    'delete_fail' => l.tr_delete_fail,
    'adopted' => l.tr_adopted,
    'listing_ok' => l.tr_listing_ok,
    'connection' => l.tr_connection,
    'profile_ok' => l.tr_profile_ok,
    'profile_none' => l.tr_profile_none,
    'profile_fail' => l.tr_profile_fail,
    'data_ok' => l.tr_data_ok,
    'data_fail' => l.tr_data_fail,
    'setting_fail' => l.tr_setting_fail,
    'req_none' => l.tr_req_none,
    'req_accepted' => l.tr_req_accepted,
    'req_declined' => l.tr_req_declined,
    'req_fail' => l.tr_req_fail,
    'req_send_fail' => l.tr_req_send_fail,
    'req_type' => l.tr_req_type,
    'req_login' => l.tr_req_login,
    'no_owner' => l.tr_no_owner,
    'own' => l.tr_own,
    'req_sent' => l.tr_req_sent,
    'saved' => l.tr_saved,
    'unsaved' => l.tr_unsaved,
    'dialer' => l.tr_dialer,
    'whatsapp' => l.tr_whatsapp,
    'mail' => l.tr_mail,
    'gallery' => l.tr_gallery,
    'receipt_big' => l.tr_receipt_big,
    'receipt_fail' => l.tr_receipt_fail,
    'sub_fail' => l.tr_sub_fail,
    'cancel' => l.tr_cancel,
    'confirm' => l.tr_confirm,
    'delete' => l.tr_delete,
    'adoption' => l.tr_adoption,
    'foster' => l.tr_foster,
    _ => message,
  };
}
