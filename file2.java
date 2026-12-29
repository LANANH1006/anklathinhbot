package com.example.fixlagapp;

import android.app.ActivityManager;
import android.content.Context;
import android.os.Bundle;
import android.view.View;
import android.widget.Button;
import android.widget.Toast;
import androidx.appcompat.app.AppCompatActivity;
import java.util.List;

public class MainActivity extends AppCompatActivity {

    @Override
    protected void onCreate(Bundle savedInstanceState) {
        super.onCreate(savedInstanceState);
        setContentView(R.layout.activity_main);

        Button btnFix = findViewById(R.id.btnFix);
        btnFix.setOnClickListener(new View.OnClickListener() {
            @Override
            public void onClick(View v) {
                clearRAM();
            }
        });
    }

    private void clearRAM() {
        ActivityManager activityManager = (ActivityManager) getSystemService(Context.ACTIVITY_SERVICE);
        List<ActivityManager.RunningAppProcessInfo> appProcesses = activityManager.getRunningAppProcesses();
        
        if (appProcesses != null) {
            for (ActivityManager.RunningAppProcessInfo appProcess : appProcesses) {
                // Không tắt ứng dụng của chính mình hoặc các tiến trình hệ thống quan trọng
                if (appProcess.importance > ActivityManager.RunningAppProcessInfo.IMPORTANCE_VISIBLE) {
                    activityManager.killBackgroundProcesses(appProcess.processName);
                }
            }
        }
        
        Toast.makeText(this, "Đã tối ưu RAM và dọn dẹp thành công!", Toast.LENGTH_SHORT).show();
    }
}
