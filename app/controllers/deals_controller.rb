class DealsController < ApplicationController
  before_action :set_airline, only: [:index, :new, :create], if: -> { params[:airline_id].present? }

  # GET /deals or /airlines/:airline_id/deals
  # Lists all deals (optionally scoped to airline)
  def index
    @deals = if @airline
      @airline.deals.order(created_at: :desc)
    else
      Deal.all.order(created_at: :desc)
    end
  end

  # GET /deals/new or /airlines/:airline_id/deals/new
  # Displays the form for creating a new deal
  def new
    @deal = if @airline
      @airline.deals.build
    else
      Deal.new
    end
  end

  # POST /deals or /airlines/:airline_id/deals
  # Receives form data and saves the new deal
  def create
    @deal = if @airline
      @airline.deals.build(deal_params)
    else
      Deal.new(deal_params)
    end

    if @deal.save
      redirect_to @deal, notice: "Deal was successfully created."
    else
      render :new, status: :unprocessable_entity
    end
  end

  # GET /deals/:id
  # Shows a single deal
  def show
    @deal = Deal.find(params[:id])
  end

  # GET /deals/:id/edit
  # Displays form pre-filled with existing deal data
  def edit
    @deal = Deal.find(params[:id])
  end

  # PATCH/PUT /deals/:id
  # Updates the deal with new data
  def update
    @deal = Deal.find(params[:id])

    if @deal.update(deal_params)
      redirect_to @deal, notice: "Deal was successfully updated."
    else
      render :edit, status: :unprocessable_entity
    end
  end

  # DELETE /deals/:id
  # Removes the deal from the database
  def destroy
    @deal = Deal.find(params[:id])
    @deal.destroy

    redirect_to deals_path, notice: "Deal was successfully deleted."
  end

  private

  def set_airline
    @airline = Airline.find(params[:airline_id])
  end

  # Strong parameters - security feature to whitelist allowed fields
  def deal_params
    params.require(:deal).permit(:airline_id, :origin, :destination, :price, :departure_date)
  end
end
