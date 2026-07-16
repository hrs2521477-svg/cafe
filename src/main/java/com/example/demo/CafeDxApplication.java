package com.example.demo; // ファイルの階層を指定

// Spring Bootを動かすための必要な外部の部品を読み込む
import org.springframework.boot.SpringApplication;
import org.springframework.boot.autoconfigure.SpringBootApplication;

@SpringBootApplication
public class CafeDxApplication {
	
	/**
	 * mainメソッド
	 * Javaプログラムが一番最初に実行するエントリポイント
	 * 要はEclipseで実行をしたとき、最初にここが呼び出される
	 */

	public static void main(String[] args) {
		
		// SpringBootアプリケーションを起動する命令
		SpringApplication.run(CafeDxApplication.class, args);
	}

}
