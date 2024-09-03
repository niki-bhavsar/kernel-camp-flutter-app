// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'contact.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class ContactAdapter extends TypeAdapter<Contact> {
  @override
  final int typeId = 0;

  @override
  Contact read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return Contact(
      id: fields[0] as String?,
      tskUserId: fields[1] as String?,
      roleId: fields[2] as String?,
      status: fields[3] as String?,
      type: fields[4] as String?,
      hireDate: fields[5] as DateTime?,
      employeeType: fields[7] as String?,
      gmailId: fields[8] as String?,
      skypeId: fields[9] as String?,
      whatsappNumber: fields[10] as String?,
      speciality: fields[11] as String?,
      officeLocation: fields[12] as String?,
      address: fields[13] as String?,
      activationCode: fields[14] as String?,
      phone: fields[15] as String?,
      birthDate: fields[6] as DateTime?,
      empOtherInterest: fields[16] as String?,
      employeeId: fields[17] as String?,
      emergencyName: fields[18] as String?,
      emergencyRelation: fields[19] as String?,
      emergencyPhone: fields[20] as String?,
      officeName: fields[21] as String?,
      firstName: fields[22] as String?,
      lastName: fields[23] as String?,
      email: fields[24] as String?,
      userRole: fields[25] as String?,
      department: fields[26] as String?,
      image: fields[27] as String?,
      expertiseLastUpdate: fields[28] as DateTime?,
      authToken: fields[29] as String?,
      hasTimeoffRequestAccess: fields[30] as bool?,
    );
  }

  @override
  void write(BinaryWriter writer, Contact obj) {
    writer
      ..writeByte(31)
      ..writeByte(0)
      ..write(obj.id)
      ..writeByte(1)
      ..write(obj.tskUserId)
      ..writeByte(2)
      ..write(obj.roleId)
      ..writeByte(3)
      ..write(obj.status)
      ..writeByte(4)
      ..write(obj.type)
      ..writeByte(5)
      ..write(obj.hireDate)
      ..writeByte(6)
      ..write(obj.birthDate)
      ..writeByte(7)
      ..write(obj.employeeType)
      ..writeByte(8)
      ..write(obj.gmailId)
      ..writeByte(9)
      ..write(obj.skypeId)
      ..writeByte(10)
      ..write(obj.whatsappNumber)
      ..writeByte(11)
      ..write(obj.speciality)
      ..writeByte(12)
      ..write(obj.officeLocation)
      ..writeByte(13)
      ..write(obj.address)
      ..writeByte(14)
      ..write(obj.activationCode)
      ..writeByte(15)
      ..write(obj.phone)
      ..writeByte(16)
      ..write(obj.empOtherInterest)
      ..writeByte(17)
      ..write(obj.employeeId)
      ..writeByte(18)
      ..write(obj.emergencyName)
      ..writeByte(19)
      ..write(obj.emergencyRelation)
      ..writeByte(20)
      ..write(obj.emergencyPhone)
      ..writeByte(21)
      ..write(obj.officeName)
      ..writeByte(22)
      ..write(obj.firstName)
      ..writeByte(23)
      ..write(obj.lastName)
      ..writeByte(24)
      ..write(obj.email)
      ..writeByte(25)
      ..write(obj.userRole)
      ..writeByte(26)
      ..write(obj.department)
      ..writeByte(27)
      ..write(obj.image)
      ..writeByte(28)
      ..write(obj.expertiseLastUpdate)
      ..writeByte(29)
      ..write(obj.authToken)
      ..writeByte(30)
      ..write(obj.hasTimeoffRequestAccess);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is ContactAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
