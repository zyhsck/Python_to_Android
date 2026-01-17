# main.py
import flet as ft
import asyncio

def main(page: ft.Page):
    # 页面设置
    page.title = "Flet安卓应用"
    page.theme_mode = ft.ThemeMode.LIGHT
    page.vertical_alignment = ft.MainAxisAlignment.CENTER
    page.horizontal_alignment = ft.CrossAxisAlignment.CENTER
    page.padding = 20
    
    # 计数器
    counter = ft.Text("0", size=50, weight=ft.FontWeight.BOLD)
    
    def increment(e):
        counter.value = str(int(counter.value) + 1)
        page.update()
    
    def decrement(e):
        counter.value = str(int(counter.value) - 1)
        page.update()
    
    def reset(e):
        counter.value = "0"
        page.update()
    
    # 构建界面
    page.add(
        ft.Column([
            ft.Icon(ft.icons.ANDROID, size=80, color=ft.colors.GREEN_400),
            ft.Text("Flet安卓应用", size=30, weight=ft.FontWeight.BOLD),
            ft.Text("简单美观的Python应用", size=16, color=ft.colors.BLUE_GREY),
            
            ft.Divider(height=40),
            
            ft.Row([
                ft.IconButton(
                    ft.icons.REMOVE_CIRCLE,
                    icon_size=40,
                    icon_color=ft.colors.RED,
                    on_click=decrement
                ),
                counter,
                ft.IconButton(
                    ft.icons.ADD_CIRCLE,
                    icon_size=40,
                    icon_color=ft.colors.GREEN,
                    on_click=increment
                ),
            ], alignment=ft.MainAxisAlignment.CENTER),
            
            ft.Divider(height=20),
            
            ft.ElevatedButton(
                "重置计数器",
                icon=ft.icons.REFRESH,
                on_click=reset,
                style=ft.ButtonStyle(
                    padding=20,
                    bgcolor=ft.colors.BLUE,
                    color=ft.colors.WHITE
                )
            ),
            
            ft.Text("点击按钮修改数字", size=14, color=ft.colors.GREY)
        ], 
        spacing=20,
        horizontal_alignment=ft.CrossAxisAlignment.CENTER)
    )

if __name__ == "__main__":
    ft.app(target=main)