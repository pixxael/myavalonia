using Avalonia.Controls;
using Avalonia.Interactivity;
using AvaloniaApplication1.Models;
using System.Collections.Generic;
using System.Linq;

namespace AvaloniaApplication1.Views.AllUserControl
{
    public partial class EditAddProductUC : UserControl
    {
        public Entities.Product _product { get; set; }
        public List<Entities.Category> categories { get; set; }
        public List<Entities.Manufacturer> manufacturers { get; set; }

        public EditAddProductUC()
        {
            InitializeComponent();
            _product = new Entities.Product();
            
            categories = Context.Connect.Categories.ToList();
            manufacturers = Context.Connect.Manufacturers.ToList();
            
            DataContext = this;
        }

        public EditAddProductUC(Entities.Product product)
        {
            InitializeComponent();
            _product = product;
            
            categories = Context.Connect.Categories.ToList();
            manufacturers = Context.Connect.Manufacturers.ToList();
            
            DataContext = this;
        }

        private void OkButton_OnClick(object? sender, RoutedEventArgs e)
        {
            if (_product == null) return;

            if (_product.Id == 0)
                Context.Connect.Products.Add(_product);
            else
                Context.Connect.Products.Update(_product);

            Context.Connect.SaveChanges();

            if (App.MainWindow != null)
                App.MainWindow.MainContentControl.Content = new MainUC();
        }
    }
}