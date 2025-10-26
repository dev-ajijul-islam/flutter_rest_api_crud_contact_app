class ContactModel{
   String ? id;
   String? name;
   String? phone;


  ContactModel({ this.id,this.name,this.phone});

  ContactModel.fromJson(Map<String,dynamic> json){
    id = json["_id"];
    name = json["name"];
    phone = json["phone"];
  }


  Map<String,dynamic> toJson(){
    final Map<String,dynamic> data = {};

    data["_id"] = id;
    data["name"] = name;
    data["phone"] = phone;
    return data;
  }

}