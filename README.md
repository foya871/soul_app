




<!--
 * @Author: wangdazhuang
 * @Date: 2024-09-27 20:48:32
 * @LastEditTime: 2025-02-18 09:25:22
 * @LastEditors: wangdazhuang
 * @Description:
 * @FilePath: /soul_app/README.md
-->

运行截图

<img width="368" height="728" alt="image" src="https://github.com/user-attachments/assets/1afbcfc4-f07a-4cfe-9fb1-149ad5e8cfe4" />
<img width="329" height="678" alt="image" src="https://github.com/user-attachments/assets/c25020aa-a9e5-4d72-a707-30e3dd891b62" />

<img width="355" height="683" alt="image" src="https://github.com/user-attachments/assets/f4bf647e-6be0-4281-9ca9-b6d7aba90cf8" />

<img width="357" height="716" alt="image" src="https://github.com/user-attachments/assets/36078c61-0f87-44e9-8ac9-e0821a7f07f9" />
<img width="357" height="674" alt="image" src="https://github.com/user-attachments/assets/01bb6d00-c08e-4f3c-8656-3a0d15cdc128" />
<img width="325" height="649" alt="image" src="https://github.com/user-attachments/assets/cfe079f6-cab7-4fb9-a479-62e1d91478a2" />
<img width="337" height="685" alt="image" src="https://github.com/user-attachments/assets/53750c49-7d5a-4a68-865f-a0916570690d" />
<img width="334" height="670" alt="image" src="https://github.com/user-attachments/assets/5a44a698-9a31-4c4d-9480-3b077c9d0bbb" />

<img width="367" height="712" alt="image" src="https://github.com/user-attachments/assets/29474a4d-7b41-4dfe-8098-82ff00e90e70" />

<img width="353" height="697" alt="image" src="https://github.com/user-attachments/assets/0b85ed0c-cf46-43f4-9ad2-078e52ff54f0" />
<img width="343" height="677" alt="image" src="https://github.com/user-attachments/assets/251ae46d-265b-4161-8a11-85fe139b9236" />
<img width="350" height="721" alt="image" src="https://github.com/user-attachments/assets/341c8873-19df-48f1-acef-92b9964887d4" />
<img width="355" height="714" alt="image" src="https://github.com/user-attachments/assets/142709fd-2ed9-47f8-acfc-3030308fa989" />

<img width="372" height="764" alt="image" src="https://github.com/user-attachments/assets/3bc331fd-2391-49ae-82d1-578a8703f224" />

# yuseman_app

cd 到当前路径
flutter pub get
dart run build_runner watch --delete-conflicting-outputs
然后再 flutter run


进入 

cd scripts
sh auto_assets.sh    


当在 ios 设备或者模拟器上 run 不起来的时候 cd 到 ios 目录下 并运行 pod install 命令，
如果还是运行不起来的话，cd 到 ios 目录下 删除 Podfile.lock 然后再运行 pod install

关于在 web 上运行调试的注意事项:

lib > src > http 目录下的两个文件

1.porxy.dart

/前端页面访问本地域名 将这里改成自己的本地 IP 地址
const String localHost = '192.168.1.248';

/// 要访问的服务端 api 地址
String realHttpURL = '<http://118.107.45.22:9754>';

2.environment_service

kbaseAPI 改成自己的本地 IP+代理端口号：

<http://192.168.1.248:5271>

3.运行 dart run porxy.dart 然后再启动 web 调试

清理缓存

```.sh
dart run build_runner clean
```

只执行一次构建并删除冲突的文件

```.sh
dart run build_runner build --delete-conflicting-outputs --verbose

```

持续监控文件变化并自动重新生成

```.sh
model报错的情况下 ，请运行这个命令：
dart run build_runner watch --delete-conflicting-outputs --verbose
```

报错图片路径找不到的话 可以运行 scripts 文件下的 auto_assets.sh 脚本
