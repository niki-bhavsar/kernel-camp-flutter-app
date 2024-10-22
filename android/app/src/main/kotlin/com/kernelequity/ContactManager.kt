package com.kernelequity

import android.app.Activity
import android.content.ContentValues
import android.content.Intent
import android.os.Bundle
import android.provider.ContactsContract
import kotlinx.coroutines.CoroutineScope
import kotlinx.coroutines.Dispatchers
import kotlinx.coroutines.launch
import kotlinx.coroutines.withContext
import java.net.URL

object ContactManager {

    fun save(activity: Activity, data: Map<String, Any>?) {
        if (data == null) return
        CoroutineScope(Dispatchers.Main).launch {
            saveContact(activity, data)
        }
    }

    private suspend fun saveContact(activity: Activity, data: Map<String, Any>) {
        val bundle = Bundle()
        bundle.putString(ContactsContract.Intents.Insert.COMPANY, "Kernel Equity")

        data["contact_name"]?.let {
            bundle.putString(ContactsContract.Intents.Insert.NAME, it.toString())
        }
        data["contact_work_email"]?.let {
            bundle.putString(ContactsContract.Intents.Insert.EMAIL, it.toString())
            bundle.putInt(
                ContactsContract.Intents.Insert.EMAIL_TYPE,
                ContactsContract.CommonDataKinds.Email.TYPE_WORK
            )
        }

        data["contact_personal_email"]?.let {
            bundle.putString(ContactsContract.Intents.Insert.SECONDARY_EMAIL, it.toString())
            bundle.putInt(
                ContactsContract.Intents.Insert.EMAIL_TYPE,
                ContactsContract.CommonDataKinds.Email.TYPE_HOME
            )
        }

        data["contact_phone"]?.let {
            bundle.putString(ContactsContract.Intents.Insert.PHONE, it.toString())
            bundle.putInt(
                ContactsContract.Intents.Insert.PHONE_TYPE,
                ContactsContract.CommonDataKinds.Phone.TYPE_MOBILE
            )
        }

        data["contact_job_title"]?.let {
            bundle.putString(ContactsContract.Intents.Insert.JOB_TITLE, it.toString())
        }

        val values = withContext(Dispatchers.IO) {
            getContentValues(data)
        }

        val intent = Intent(Intent.ACTION_INSERT)
        intent.putExtras(bundle)
        intent.type = ContactsContract.RawContacts.CONTENT_TYPE
        intent.putParcelableArrayListExtra(ContactsContract.Intents.Insert.DATA, values)
        intent.flags =
            Intent.FLAG_ACTIVITY_MULTIPLE_TASK or Intent.FLAG_ACTIVITY_NO_HISTORY or Intent.FLAG_ACTIVITY_CLEAR_TOP
        activity.startActivity(intent)
    }

    private fun getContentValues(
        data: Map<String, Any>
    ): ArrayList<ContentValues> {
        val contentValues = ArrayList<ContentValues>()

        data["contact_birth_date"]?.let {
            val rowBirthDate = ContentValues()
            rowBirthDate.put(
                ContactsContract.Data.MIMETYPE,
                ContactsContract.CommonDataKinds.Event.CONTENT_ITEM_TYPE
            )
            rowBirthDate.put(ContactsContract.CommonDataKinds.Event.START_DATE, it.toString())
            rowBirthDate.put(
                ContactsContract.CommonDataKinds.Event.TYPE,
                ContactsContract.CommonDataKinds.Event.TYPE_BIRTHDAY
            )
            contentValues.add(rowBirthDate)
        }

        data["contact_hire_date"]?.let {
            val rowHireDate = ContentValues()
            rowHireDate.put(
                ContactsContract.Data.MIMETYPE,
                ContactsContract.CommonDataKinds.Event.CONTENT_ITEM_TYPE
            )
            rowHireDate.put(ContactsContract.CommonDataKinds.Event.START_DATE, it.toString())
            rowHireDate.put(
                ContactsContract.CommonDataKinds.Event.TYPE,
                ContactsContract.CommonDataKinds.Event.TYPE_CUSTOM
            )
            rowHireDate.put(
                ContactsContract.CommonDataKinds.Event.LABEL,
                "Joining Date @KernelEquity"
            )
            contentValues.add(rowHireDate)
        }

        data["contact_image_url"]?.let {
            val rowPhoto = ContentValues()
            rowPhoto.put(
                ContactsContract.Data.MIMETYPE,
                ContactsContract.CommonDataKinds.Photo.CONTENT_ITEM_TYPE
            )
            rowPhoto.put(
                ContactsContract.CommonDataKinds.Photo.PHOTO,
                URL(it.toString()).readBytes()
            )
            contentValues.add(rowPhoto)
        }

        return contentValues
    }

}