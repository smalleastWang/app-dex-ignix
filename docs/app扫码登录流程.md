1.桌面web端向后端请求app登录二维码编码接口获取二维码编码,自行生成图片二维码并且订阅app申请登录的websocket
  app登录二维码接口:
    路径:account/login/app/grant/code
    请求：Get
    参数：无参
    结果：
        {
            "errno": "200",
            "msg": "success",
            "data": {
                "code": "0c70d17a-383667022044905472-349926372472776704",
                "exp": 1745478415,
                "account_id": 349926372472776704,
                "str_account_id": "349926372472776704",
                "is_exp":false
            }
        }

  app申请登录websocket订阅：
    路径：跟之前的一样
    订阅参数: {"action":"subscribe","args":["login_app_apply"]}
    订阅成功返回结果: {"action":"subscribe","status":true,"data":"login_app_apply"}
    订阅后的推送数据：
        {"group":"login_app_apply","uid":349926372472776704,"data":"3cef3ec1-383599362682821632-349926372472776704"}


2.手机端扫描该二维码解析出编码,将该编码作为apikey订阅桌面端登录验证结果的私有websocket,ws订阅成功后调用申请登录接口
  桌面端登录验证结果的私有websocket：
    链接:login/app/apply?PLATFORM=?&API-KEY=?  (其中PLATFORM表示订阅的平台 手机端支持的类型ios、android)
    订阅参数: {"action":"subscribe","args":["login_app_grant"]}
    订阅成功返回结果:{"action":"subscribe","status":true,"data":"login_app_grant"}
    订阅后的推送数据：
        {
        "group": "login_app_grant",
        "uid": 349926372472776704,
        "data": {
                "account_id": 349926372472776704,
                "str_account_id": "349926372472776704",
                "type": "allow",  --allow：同意 deny: 拒绝
                "token": "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJleHAiOjE3NDgwNTcwOTcsImp3dElkIjoiZGI1MDViNDQtNzFiNS00MTI2LTkxYTUtOTIyMjYwMDNiZDg4Iiwib3JpZ19pYXQiOjE3NDU0NjUwOTcsInRrVmFsU3RhIjp0cnVlLCJ1c2VySWQiOiIzNDk5MjYzNzI0NzI3NzY3MDQiLCJ1c2VyTGFzdExvZ2luQXQiOiIyMDI1LTA0LTI0VDAzOjI0OjU3LjYzNzU3Nzk5M1oiLCJ1c2VyUm9sZVR5cGUiOiIwIn0.Op8JLKIQwyfy-xQ7JU5j4qoFX8JFSqWH8_yGbQYub0Q",
                "code": "3cef3ec1-383599362682821632-349926372472776704"
               }
        }
    备注：
       1.需要验证ws推送的data跟app登录二维码返回的结果是否一致,不一致不可用
       2.收到ws推送的有效数据后，断开ws链接
    测试要点:
       1.这个ws链接只能订阅login_app_grant可成功，其它会报没权限
    
  申请登录接口:
    路径：public/apply/login/app
    请求:Post
    参数：
        {
        "type":"apply",
        "code":"3cef3ec1-383599362682821632-349926372472776704"
        }
        其中code就是解析出来的二维码编码
    结果：
        {
            "errno": "200",
            "msg": "success",
            "data": {
                "code": "f248f050-383667548631384064-349926372472776704",
                "exp": 1745478540,
                "account_id": 349926372472776704,
                "str_account_id": "349926372472776704",
                "is_exp":false
            }
        }


3.后端在手机端发送登录申请后,给桌面web端推送一条手机端已经扫描完毕待桌面端验证的ws消息(该ws就是1中订阅的),此时桌面web端页面弹出确定和取消按钮,点击之后桌面web端调用后端授权登录接口将验证结果传给后端
  授权登录接口:
    路径：account/grant/login/app
    请求:Post
    参数：
        {
        "type":"allow",
        "code":"3cef3ec1-383599362682821632-349926372472776704"
       }
        其中code就是解析出来的二维码编码，type的枚举值allow、deny
    结果：
       {
        "errno": "200",
        "msg": "success"
       } 

 备注:前端页面需要验证ws推送的data跟app登录二维码返回的结果是否一致

4.后端收到桌面web端验证结果后,给手机端推送该验证结果.如果通过,推送的验证结果数据中会带有访问token,手机端断开该websocket链接且跳转到交易页面
  
  备注:手机端需要验证ws消息的数据是否跟扫码获取的code一致,不一致不可用


备注：1.登录二维码有时效性，超过时效手机端不能订阅和桌面web端点击确定后端也是验证失败
      2.手机端设备需要提前报备到平台(暂未实现，看看要不要)