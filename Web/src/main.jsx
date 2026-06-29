import React from 'react';
import ReactDOM from 'react-dom/client';
import App from './App.jsx';
import './index.css';

import { API_BASE_URL } from "./utils/constants";

const originalFetch = window.fetch;
window.fetch = async (...args) => {
  let response = await originalFetch(...args);
  
  if (response.status === 401) {
    const url = typeof args[0] === 'string' ? args[0] : args[0]?.url || '';
    
    // Nếu API đang gọi không phải là refresh token
    if (!url.includes('/auth/refresh')) {
      const refreshToken = window.localStorage.getItem("refresh_token") || window.sessionStorage.getItem("refresh_token");
      
      if (refreshToken) {
        try {
          const refreshRes = await originalFetch(`${API_BASE_URL}/auth/refresh`, {
            method: 'POST',
            headers: { 'Content-Type': 'application/json' },
            body: JSON.stringify({ refresh_token: refreshToken })
          });
          
          if (refreshRes.ok) {
            const data = await refreshRes.json();
            const storage = window.localStorage.getItem("token") ? window.localStorage : window.sessionStorage;
            storage.setItem("token", data.access_token);
            storage.setItem("refresh_token", data.refresh_token);
            
            // Tạo request mới với token mới
            const newArgs = [...args];
            const originalOptions = newArgs[1] || {};
            newArgs[1] = {
              ...originalOptions,
              headers: {
                ...originalOptions.headers,
                Authorization: `Bearer ${data.access_token}`
              }
            };
            
            // Retry API cũ
            return await originalFetch(...newArgs);
          }
        } catch (e) {
          console.error('Lỗi khi gọi API refresh token:', e);
        }
      }
    }
    
    // Nếu không có refresh token hoặc refresh thất bại
    window.localStorage.removeItem("token");
    window.sessionStorage.removeItem("token");
    window.localStorage.removeItem("refresh_token");
    window.sessionStorage.removeItem("refresh_token");
    window.location.href = "/login";
  }
  return response;
};

ReactDOM.createRoot(document.getElementById('root')).render(
  <React.StrictMode>
    <App />
  </React.StrictMode>,
);