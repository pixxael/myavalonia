using Avalonia.Controls;
using Avalonia.Interactivity;
using AvaloniaApplication1.Models;
using System.Collections.Generic;
using System.Linq;

namespace AvaloniaApplication1.Views.AllUserControl
{
    public partial class OrdersUC : UserControl
    {
        public List<Entities.Order> OrdersList { get; set; } = new List<Entities.Order>();

        public OrdersUC()
        {
            InitializeComponent();
            DataContext = this;

            // Менеджер (2) не может изменять и удалять заказы
            if (App.CurrentUserRoleId == 2)
            {
                EditOrderButton.IsVisible = false;
                DeleteOrderButton.IsVisible = false;
            }
        }

        private void Control_OnLoaded(object? sender, RoutedEventArgs e)
        {
            OrdersList = Context.Connect.Orders.ToList();
            OrderListBox.ItemsSource = OrdersList;
        }

        private void AddOrderButton_OnClick(object? sender, RoutedEventArgs e)
        {
            System.Console.WriteLine("Добавление заказа (доступно Менеджеру и Админу)");
            // Здесь позже будет вызов окна добавления заказа
        }

        private void EditOrderButton_OnClick(object? sender, RoutedEventArgs e)
        {
            System.Console.WriteLine("Редактирование заказа (только Админ)");
        }

        private void DeleteOrderButton_OnClick(object? sender, RoutedEventArgs e)
        {
            if (OrderListBox.SelectedItem is Entities.Order selectedOrder)
            {
                Context.Connect.Orders.Remove(selectedOrder);
                Context.Connect.SaveChanges();
                
                OrdersList = Context.Connect.Orders.ToList();
                OrderListBox.ItemsSource = OrdersList;
            }
        }

        private void BackButton_OnClick(object? sender, RoutedEventArgs e)
        {
            if (App.MainWindow != null)
                App.MainWindow.MainContentControl.Content = new MainUC();
        }
    }
}