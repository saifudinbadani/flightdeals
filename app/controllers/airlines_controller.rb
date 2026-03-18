class AirlinesController < ApplicationController
  # GET /airlines
  def index
    @airlines = Airline.all.order(:name)
  end

  # GET /airlines/:id
  def show
    @airline = Airline.find(params[:id])
    @deals = @airline.deals.order(created_at: :desc)
  end

  # GET /airlines/new
  def new
    @airline = Airline.new
  end

  # POST /airlines
  def create
    @airline = Airline.new(airline_params)

    if @airline.save
      redirect_to @airline, notice: "Airline was successfully created."
    else
      render :new, status: :unprocessable_entity
    end
  end

  # GET /airlines/:id/edit
  def edit
    @airline = Airline.find(params[:id])
  end

  # PATCH/PUT /airlines/:id
  def update
    @airline = Airline.find(params[:id])

    if @airline.update(airline_params)
      redirect_to @airline, notice: "Airline was successfully updated."
    else
      render :edit, status: :unprocessable_entity
    end
  end

  # DELETE /airlines/:id
  def destroy
    @airline = Airline.find(params[:id])
    @airline.destroy

    redirect_to airlines_path, notice: "Airline was successfully deleted."
  end

  private

  def airline_params
    params.require(:airline).permit(:name, :code)
  end
end
