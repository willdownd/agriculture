import 'package:agriculture/login/forget.dart';
import 'package:agriculture/login/register.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';

import '../main.dart';
import 'Privacy.dart';

class AnimatedLogo extends StatefulWidget {
  @override
  _AnimatedLogoState createState() => _AnimatedLogoState();
}

class _AnimatedLogoState extends State<AnimatedLogo>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: Duration(seconds: 1),
    );
    _controller.repeat(reverse: true); // 循环动画
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _controller,
      builder: (BuildContext context, Widget? child) {
        return Transform.scale(
          scale: 0.9 + _controller.value * 0.1, // 缩放因子在0.5和1之间变化
          child: Image.asset(
              "assets/logo.jpg"
          ),
        );
      },
    );
  }
}


class LoginPage extends StatefulWidget {
  @override
  _LoginPageState createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final _formKey = GlobalKey<FormState>();

  late String _userID;
  late String _password;
  bool _isChecked = true;
  IconData _checkIcon = Icons.check_box;

  void _onLogin() {
    final form = _formKey.currentState;
    if (form?.validate() ?? false) {
      form?.save();
      if (_userID.isEmpty) {
        _showMessageDialog('账号不能为空~');
        return;
      }
      if (_password.isNotEmpty && _password.length < 6) {
        _showMessageDialog('密码不能少于6位！且至少一位字母或数字');
        return;
      }
      if (_password.isEmpty) {
        _showMessageDialog('密码不能为空~');
        return;
      }
      ;

      Navigator.push(context, MaterialPageRoute(builder: (context) => Major()));
    }
  }

  void _showMessageDialog(String message) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text('提示'),
          content: Text(message),
          actions: <Widget>[
            FloatingActionButton(
              child: Text("ok"),
              onPressed: () {
                Navigator.of(context).pop();
              },
            ),
          ],
        );
      },
    );
  }

  Widget _showEmailInput() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(15.0, 10.0, 0.0, 0.0),
      child: TextFormField(
        maxLines: 1,
        keyboardType: TextInputType.emailAddress,
        autofocus: false,
        style: TextStyle(fontSize: 13),
        decoration: InputDecoration(
          border: InputBorder.none,
          labelText: '账号',
          hintText: '请输入你的账号',
          icon: Icon(
            Icons.email,
            color: Colors.grey,
          ),
        ),
        onSaved: (value) => _userID = value?.trim() as String,
      ),
    );
  }

  Widget _showPasswordInput() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(15.0, 10.0, 0.0, 0.0),
      child: TextFormField(
        obscureText: true,
        style: TextStyle(fontSize: 13),
        decoration: InputDecoration(
          border: InputBorder.none,
          labelText: '密码',
          hintText: '请输入你的密码',
          icon: Icon(
            Icons.lock,
            color: Colors.grey,
          ),
        ),
        onSaved: (value) => _password = value!,
      ),
    );
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CupertinoNavigationBar(
        backgroundColor: Colors.white,
        middle: const Text('登录'),
      ),
      body: ListView(
        children: <Widget>[
          Container(
            padding: const EdgeInsets.only(top: 25),
            height: 210,
            child: Image.asset("assets/b.jpeg"),
          ),
          Form(
            key: _formKey,
            child: Container(
              height: 150,
              padding: const EdgeInsets.fromLTRB(25, 0, 25, 0),
              child: Card(
                child: Column(
                  children: <Widget>[
                    _showEmailInput(),
                    Divider(
                      height: 0.5,
                      indent: 16.0,
                      color: Colors.grey[300],
                    ),
                    _showPasswordInput(),
                  ],
                ),
              ),
            ),
          ),
          Container(
            height: 60,
            padding: const EdgeInsets.fromLTRB(35, 30, 35, 0),
            child: ElevatedButton(
              child: Text(
                "登录",
                style: TextStyle(
                  color: Colors.white,
                ),
                //selectionColor: Colors.white,
                textScaleFactor: 1.5,
              ),
              style: ElevatedButton.styleFrom(
                primary: Color.fromRGBO(181, 231, 253, 100),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(100.0),
                ),
              ),
              onPressed: _onLogin,
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(40, 20, 20, 0),
            child: Column(
              children: [
                Row(
                  children: [
                    Expanded(
                        child: Row(
                      children: [
                        Text("没有账号进行",style: TextStyle(color: Colors.black, fontSize: 15),),
                        InkWell(
                          onTap: (){
                            Navigator.push(context, MaterialPageRoute(builder: (context) => RegisterPage()));
                          },
                          child: Text(
                            "注册",
                              style: TextStyle(
                                  color: Colors.lightBlue,
                                  fontWeight: FontWeight.bold
                              ),
                          ),
                        ),
                        SizedBox(width: 90),
                        InkWell(
                          onTap: (){
                            Navigator.push(context, MaterialPageRoute(builder: (context) => ForgetPage()));
                          },
                          child: Text(
                            "找回密码？",
                            style: TextStyle(
                                color: Colors.lightBlue,
                                fontWeight: FontWeight.bold
                            ),
                          ),
                        ),
                      ],
                     ),
                    ),
                  ],
                ),
                SizedBox(
                  height: 170,
                  child: Align(
                    alignment: Alignment.centerRight,
                    child: AnimatedLogo(),
                  ),
                ),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: <Widget>[
                    IconButton(
                      icon: Icon(_checkIcon),
                      color: Colors.lightBlue[200],
                      onPressed: () {
                        setState(() {
                          _isChecked = !_isChecked;
                          _checkIcon = _isChecked ? Icons.check_box : Icons
                              .check_box_outline_blank;
                        });
                      },
                    ),
                    Expanded(
                      child: RichText(
                        text: TextSpan(
                            text: '我已经详细阅读并同意',
                            style: TextStyle(color: Colors.black, fontSize: 13),
                            children: [
                              TextSpan(
                                text: '《用户协议》',
                                style: TextStyle(color: Theme
                                    .of(context)
                                    .primaryColor),
                                recognizer: TapGestureRecognizer()
                                  ..onTap = () {
                                    Navigator.of(context)
                                        .push(
                                        MaterialPageRoute(builder: (context) {
                                          return PrivacyView(data: '', keys: [],);
                                        }));
                                  },
                              ),
                              TextSpan(text: '和'),
                              TextSpan(
                                text: '《隐私政策》',
                                style: TextStyle(color: Theme
                                    .of(context)
                                    .primaryColor),
                                recognizer: TapGestureRecognizer()
                                  .. onTap = () {
                                  Navigator.push(context,
                                    MaterialPageRoute(builder: (context) {
                                      return PrivacyView(data: '', keys: [],);
                                    }),
                                  );
                                },
                              ),
                            ]
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
