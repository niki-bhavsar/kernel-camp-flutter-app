importScripts("https://www.gstatic.com/firebasejs/10.7.0/firebase-app-compat.js");
importScripts("https://www.gstatic.com/firebasejs/10.7.0/firebase-messaging-compat.js");

// Your web app's Firebase configuration
// For Firebase JS SDK v7.20.0 and later, measurementId is optional
const firebaseConfig = {
    apiKey: "AIzaSyDtMnUu7Vb9Qu5rZPujO4seXrwGfEK9LIs",
    authDomain: "kernel-camp.firebaseapp.com",
    projectId: "kernel-camp",
    storageBucket: "kernel-camp.appspot.com",
    messagingSenderId: "636486050786",
    appId: "1:636486050786:web:1d61aa95db1ec318b04fbb",
    measurementId: "G-LL3ZN8DXQM"
};

// Initialize Firebase
firebase.initializeApp(firebaseConfig);

// Optional:
// const messaging = firebase.messaging();
// messaging.onBackgroundMessage((message) => {
//   console.log("onBackgroundMessage", message);
// });