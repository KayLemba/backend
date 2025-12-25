require "csv"

class AssetsController < ApplicationController
  def index
    assets = Asset.all
    if params[:q]
      q = "%#{params[:q]}%"
      assets = assets.where("device ILIKE ? OR category ILIKE ?", q, q)
    end
    render json: assets
  end

  def create
    asset = Asset.create!(asset_params)
    log(asset, "CREATED")
    render json: asset
  end

  def destroy
    asset = Asset.find(params[:id])
    asset.destroy
    log(asset, "DELETED")
  end

  def export
    csv = CSV.generate(headers: true) do |c|
      c << Asset.column_names
      Asset.all.each { |a| c << a.attributes.values }
    end
    send_data csv, filename: "assets.csv"
  end

  private

  def asset_params
    params.require(:asset).permit(:category, :device, :serial, :asset_location, :user_location, :estimated_value)
  end

  def log(asset, action)
    AssetHistory.create!(
      asset: asset,
      action: action,
      performed_by: @current_user.email
    )
  end
end
