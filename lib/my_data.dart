class MyData {
  final String name;
  final String email;
  final String pwd;
  final String img;
  MyData(this.name, this.email, this.pwd, this.img);
}

class MySchedule {
  final String med;
  final String dose;
  final String time;
  MySchedule( this.med, this.dose, this.time);
}

class MyAppointment {
  final String date;
  final String location;
  final String time;
  MyAppointment(this.date, this.location, this.time);
}

class MyArticle {
  final String title;
  final String desc;
  final String author;
  MyArticle(this.title, this.desc, this.author);
}

class MyContact {
  final String user;
  final String name;
  final String relatsh;
  final String number;
  MyContact(this.user, this.name, this.relatsh, this.number);
}