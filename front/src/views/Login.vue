<template>
  <div class="big">
    <div class="container1">
      <div class="from-box" id="form-box">
        <!--注册-->
        <form :model="reg" class="register-box hidden" id="register-box">
          <h1>register</h1>
          <input v-model="reg.name" type="text" placeholder="用户名">
          <input v-model="reg.password" type="password" placeholder="密码">
          <el-select v-model="reg.role" placeholder="请选择分组" style="width: 80%;padding:15px">
            <el-option label="分组1" value="TEACHER"></el-option>
            <el-option label="分组2" value="STUDENT"></el-option>
          </el-select>
          <button type='button' @click="register">注册</button>
        </form>
        <!--登录-->
        <form :model="user" class="login-box" id="login-box">
          <h1>login</h1>
          <input v-model="user.name" type="text" placeholder="用户名">
          <input v-model="user.password" type="password" placeholder="密码">
          <div style="display: flex; justify-content: center">
            <input v-model="user.verCode" style="width: 30%; margin-right: 10px" placeholder="验证码">
            <img :src="captchaUrl" @click="clickImg()" width="120px" height="33px" />
          </div>
          <button type='button' @click="login">登录</button>
        </form>
      </div>
      <div class="con-box left" id="left">
        <h2>欢迎来到<span>彭增君-chat平台</span></h2>
        <p>畅所欲言地<span>聊天</span>吧</p>
        <img src="../assets/1.png" alt="" />
        <p>已有帐号？</p>
        <button @click="changeToLogin">去登录</button>
      </div>
      <div class="con-box right" id="right">
        <h2>欢迎来到<span>彭增君-chat平台</span></h2>
        <p>畅所欲言地<span>聊天</span>吧</p>
        <img src="../assets/2.png" alt="" />
        <p>没有帐号？</p>
        <button @click="changeToRegister">去注册</button>
      </div>
    </div>
  </div>
</template>

<script>

import request from "@/utils/request";

export default {
  name: "Login",
  data() {
    return {
      user: { name: 'PZJ666', password: '123456', verCode: '' },
      reg: { name: '', password: '', role: '' },
      captchaUrl: "",
      key: "",
    }
  },
  // 页面加载的时候，做一些事情，在created里面
  created() {
    this.key = Math.random();
    this.captchaUrl = "http://localhost:8080/captcha?key=" + this.key;
  },
  // 定义一些页面上控件出发的事件调用的方法
  methods: {
    login() {
      request.post("/user/login?key=" + this.key, this.user).then(res => {
        if (res.code === '0') {
          this.$message.success('登录成功');
          localStorage.setItem("user", JSON.stringify(res.data));
          this.$router.push("/");
        } else {
          this.$message.error(res.msg);
          this.key = Math.random();
          this.captchaUrl = "http://localhost:8080/captcha?key=" + this.key;
        }
      })
    },
    register() {
      request.post("/user/register", this.reg).then(res => {
        if (res.code === '0') {
          this.$message({
            message: '注册成功',
            type: 'success'
          });
        } else {
          this.$message({
            message: res.msg,
            type: 'error'
          });
        }
      })
    },
    clickImg() {
      this.key = Math.random();
      this.captchaUrl = "http://localhost:8080/captcha?key=" + this.key;
    },
    changeToLogin() {
      document.getElementById('form-box').style.transform = 'translateX(0%)';
      document.getElementById('register-box').classList.add('hidden');
      document.getElementById('login-box').classList.remove('hidden');

    },
    changeToRegister() {
      document.getElementById('form-box').style.transform = 'translateX(83%)';
      document.getElementById('register-box').classList.remove('hidden');
      document.getElementById('login-box').classList.add('hidden');
    },
  }
}
</script>

<style scoped>
* {
  /*初始化 */
  padding: 0;
  margin: 0;
}

.p {
  margin-bottom: 0rem;
}

.big {
  /*100%窗口高度*/
  height: 100vh;
  display: flex;
  align-items: center;
  justify-content: center;
  /*渐变背景*/
  background: linear-gradient(200deg, #c0e6ef, rgb(252, 237, 240));
}

.container1 {
  background-color: #fff;
  width: 650px;
  height: 415px;
  /*一些阴影*/
  box-shadow: 5px 5px 5px rgba(0, 0, 0, 0.1);
  /*相对定位*/
  position: relative;
}

.from-box {
  position: absolute;
  top: -10%;
  left: 5%;
  background-color: rgb(162, 200, 242);
  width: 320px;
  height: 500px;
  border-radius: 5px;
  box-shadow: 2px 0 10px rgba(0, 0, 0, 0.1);
  /*弹性布局水平居中*/
  display: flex;
  justify-content: center;
  align-items: center;
  z-index: 2;
  /*动画 滑动时先加速再减速*/
  transition: 0.5s ease-in-out;
}

.register-box,
.login-box {
  /*弹性布局垂直排列*/
  display: flex;
  flex-direction: column;
  align-items: center;
  width: 100%;
}

.hidden {
  display: none;
  transition: 0.5s;
}

h1 {
  text-align: center;
  margin-bottom: 25px;
  /*大写*/
  text-transform: uppercase;
  color: #fff;
  /*字体间距*/
  letter-spacing: 5px;
}

input {
  background-color: transparent;
  width: 70%;
  color: #fff;
  border: none;
  /*下边框样式*/
  border-bottom: 1px solid rgba(255, 244, 244, 0.4);
  padding: 10px 0;
  text-indent: 10px;
  margin: 8px 0;
  font-size: 14px;
  letter-spacing: 2px;
}

input::placeholder {
  color: #fff;
}

input:focus {
  color: rgb(98, 123, 173);
  outline: none;
  border-bottom: 1px solid #627dad80;
  transition: 0.5s;
}

input:focus::placeholder {
  opacity: 0;
}

.from-box button {

  width: 70%;
  margin-top: 35px;
  background-color: #f6f6f6;
  outline: none;
  border-radius: 8px;
  padding: 13px;
  color: #6280ad;
  letter-spacing: 2px;
  border: none;
  cursor: pointer;
}

.from-box button:hover {
  background-color: #9eb6e8;
  color: #f6f6f6;
  transition: background-color 3ms ease;
}

.con-box {
  width: 50%;
  display: flex;
  flex-direction: column;
  justify-content: center;
  align-items: center;
  position: absolute;
  top: 50%;
  transform: translateY(-50%);
}

.con-box.left {
  left: -2%;
}

.con-box.right {
  right: -2%;
}

.con-box h2 {
  color: #8ea3af;
  font-size: 25px;
  font-weight: bold;
  letter-spacing: 3px;
  text-align: center;
  margin-bottom: 4px;
}

.con-box p {
  font-size: 12px;
  letter-spacing: 2px;
  color: #9099a9;
  text-align: center;
}

.con-box span {
  color: #a9bcda;
}

.con-box img {
  width: 150px;
  height: 150px;
  opacity: 0.9;
  margin: 40px 0;
}

.con-box button {
  margin-top: 3%;
  background-color: #fff;
  color: #6289ad;
  border: 1px solid #b7c9d8;
  padding: 6px 10px;
  letter-spacing: 1px;
  outline: none;
  cursor: pointer;
  border-radius: 5px;
}

.con-box button:hover {
  background-color: #6280ad;
  color: #f6f6f6;
}
</style>
