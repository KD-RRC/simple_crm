ActiveAdmin.register Customer do
  permit_params :full_name, :phone_number, :email_address, :notes

  index do
    selectable_column
    id_column
    column :full_name
    column :phone_number
    column :email_address
    column "Actions" do |customer|
      links = []
      links << link_to("View", admin_customer_path(customer))
      links << link_to("Edit", edit_admin_customer_path(customer))
      links << button_to("Delete", admin_customer_path(customer), method: :delete, form: { style: "display:inline" })
      safe_join(links, " | ")
    end
  end

  filter :full_name
  filter :email_address

  form do |f|
    f.inputs do
      f.input :full_name
      f.input :phone_number
      f.input :email_address
      f.input :notes
    end
    f.actions
  end

  config.clear_action_items!

  action_item :edit, only: :show do
    link_to "Edit Customer", edit_admin_customer_path(customer)
  end
  action_item :delete, only: :show do
    button_to "Delete Customer", admin_customer_path(customer), method: :delete, form: { style: "display:inline" }
  end

  show do
    attributes_table do
      row :full_name
      row :phone_number
      row :email_address
      row :notes
      row :created_at
      row :updated_at
    end
  end
end