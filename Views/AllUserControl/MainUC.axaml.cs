using Avalonia.Controls;
using Avalonia.Interactivity;
using AvaloniaApplication1.Models;
using AvaloniaApplication1.AllWindows;
using System.Collections.Generic;
using System.Linq;

namespace AvaloniaApplication1.Views.AllUserControl
{
    public partial class MainUC : UserControl
    {
        private List<Entities.Product> _allProducts = new List<Entities.Product>();
        public List<Entities.Product> ProductList { get; set; } = new List<Entities.Product>();

        public MainUC()
        {
            InitializeComponent();
            DataContext = this; 

            // Разграничение прав
            if (App.CurrentUserRoleId != 1) 
            {
                AddButton.IsVisible = false;
                EditButton.IsVisible = false;
                DeleteButton.IsVisible = false;
            }
        }

        private void Control_OnLoaded(object? sender, RoutedEventArgs e)
        {
            // Просто загружаем товары без сложных Include
            _allProducts = Context.Connect.Products.ToList();
            ProductListBox.ItemsSource = _allProducts;
        }

        // Поиск
        private void SearchTextBox_TextChanged(object? sender, TextChangedEventArgs e)
        {
            if (SearchTextBox == null || ProductListBox == null) return;
            string searchText = SearchTextBox.Text?.ToLower() ?? "";

            if (string.IsNullOrWhiteSpace(searchText))
            {
                ProductListBox.ItemsSource = _allProducts; 
            }
            else
            {
                var filtered = _allProducts.Where(p => p.Name != null && p.Name.ToLower().Contains(searchText)).ToList();
                ProductListBox.ItemsSource = filtered;
            }
        }

        // Кнопки
        private void AddButton_OnClick(object? sender, RoutedEventArgs e)
        {
            if (App.MainWindow != null)
                App.MainWindow.MainContentControl.Content = new EditAddProductUC();
        }

        private void EditButton_OnClick(object? sender, RoutedEventArgs e)
        {
            if (ProductListBox.SelectedItem is Entities.Product selectedProduct)
            {
                if (App.MainWindow != null)
                    App.MainWindow.MainContentControl.Content = new EditAddProductUC(selectedProduct);
            }
            else
            {
                ShowMessage("Сначала выберите товар!");
            }
        }

        private void DeleteButton_OnClick(object? sender, RoutedEventArgs e)
        {
            if (ProductListBox.SelectedItem is Entities.Product selectedProduct)
            {
                // Проверяем, есть ли в заказах (если поля ProductId нет в OrderItems, замени на нужное)
                bool isInOrders = false;
                try { isInOrders = Context.Connect.OrderItems.Any(o => o.ProductId == selectedProduct.Id); } catch { }

                if (isInOrders)
                {
                    ShowMessage("Этот товар нельзя удалить, он находится в заказе!");
                }
                else
                {
                    Context.Connect.Products.Remove(selectedProduct);
                    Context.Connect.SaveChanges();
                    
                    _allProducts = Context.Connect.Products.ToList();
                    ProductListBox.ItemsSource = _allProducts;
                    
                    ShowMessage("Товар успешно удален!");
                }
            }
            else
            {
                ShowMessage("Сначала выберите товар!");
            }
        }

        private void ShowMessage(string text)
        {
            var msgBox = new MessageBoxWindow(text);
            if (App.MainWindow != null) 
                msgBox.ShowDialog(App.MainWindow);
        }
    }
}