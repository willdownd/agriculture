import 'package:agriculture/login/loginpage.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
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


class ForgetPage extends StatefulWidget {
  @override
  _ForgetPageState createState() => _ForgetPageState();
}

class _ForgetPageState extends State<ForgetPage> {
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
        _showMessageDialog('验证码不能少于6位！且至少一位字母或数字');
        return;
      }
      if (_password.isEmpty) {
        _showMessageDialog('验证码不能为空~');
        return;
      }
      Navigator.push(context, MaterialPageRoute(builder: (context) => MIMAPAGE()));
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
          labelText: '手机号',
          hintText: '请输入你的手机号',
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
          labelText: '验证码',
          hintText: '请输入发送到手机中的验证码',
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
        middle: const Text('忘记密码？'),
      ),
      body: ListView(
        children: <Widget>[
          Container(
            padding: const EdgeInsets.only(top: 40),
            height: 200,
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
            height: 70,
            padding: const EdgeInsets.fromLTRB(35, 30, 35, 0),
            child: ElevatedButton(
              child: Text(
                "确定",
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
                SizedBox(height: 20),
                SizedBox(
                  height: 160,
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
class MIMAPAGE extends StatefulWidget {
  const MIMAPAGE({super.key});

  @override
  State<MIMAPAGE> createState() => _MIMAPAGEState();
}

class _MIMAPAGEState extends State<MIMAPAGE> {
  final _formKey = GlobalKey<FormState>();

  late String _userID;
  late String _password;
  late String _passwordAgain;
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
      if(_password!=_passwordAgain){
        _showDialog();
        return;
      }
      Navigator.push(context, MaterialPageRoute(builder: (context) => MIMAPAGE()));
    }
  }
  void _showDialog(){
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text('提示'),
          content: Text("两次输入密码不一致，请重新输入！"),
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
        onSaved: (value) => _passwordAgain = value!,
      ),
    );
  }
  Widget _showPasswordInputagain() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(15.0, 10.0, 0.0, 0.0),
      child: TextFormField(
        obscureText: true,
        style: TextStyle(fontSize: 13),
        decoration: InputDecoration(
          border: InputBorder.none,
          labelText: '再次输入密码',
          hintText: '请再次输入你的密码',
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
        middle: const Text('重置密码'),
      ),
      body: ListView(
        children: <Widget>[
          Container(
            padding: const EdgeInsets.only(top: 25),
            height: 200,
            child: Image.asset("assets/b.jpeg"),
          ),
          Form(
            key: _formKey,
            child: Container(
              height: 160,
              padding: const EdgeInsets.fromLTRB(25, 0, 25, 0),
              child: Card(
                child: Column(
                  children: <Widget>[
                    _showPasswordInput(),
                    Divider(
                      height: 0.5,
                      indent: 16.0,
                      color: Colors.grey[300],
                    ),
                    _showPasswordInputagain(),
                  ],
                ),
              ),
            ),
          ),
          Container(
            height: 70,
            padding: const EdgeInsets.fromLTRB(35, 30, 35, 0),
            child: ElevatedButton(
              child: Text(
                "确定",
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
                SizedBox(height: 20),
                SizedBox(
                  height: 180,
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

