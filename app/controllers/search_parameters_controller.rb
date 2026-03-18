class SearchParametersController < ApplicationController
  def new
    # Create a new (unsaved) SearchParameter object
    # The '@' makes it an instance variable, available in the view
    @search_parameter = SearchParameter.new
  end

  def create
    # Create a new SearchParameter with parameters from the form
    @search_parameter = SearchParameter.new(search_parameter_params)

    # Try to save to database
    # .save returns true if successful, false if validations fail
    if @search_parameter.save
      # Success! Redirect to a results page (we'll build this later)
      # For now, redirect to show the search parameters
      redirect_to search_path(@search_parameter), notice: "Search parameters saved! API integration coming soon."
    else
      # Validation failed - re-render the form with error messages
      # The @search_parameter object contains the errors
      render :new, status: :unprocessable_entity
    end
  end

  def show
    # Find the search parameter by ID from the URL
    @search_parameter = SearchParameter.find(params[:id])
  end

  private

  # Strong Parameters - security feature
  # Only allow these specific fields from the form
  # This prevents malicious users from setting fields they shouldn't
  def search_parameter_params
    # params is a hash of all data from the form
    # .require(:search_parameter) ensures we have a search_parameter key
    # .permit(...) whitelists which fields are allowed
    params.require(:search_parameter).permit(
      :origin,
      :destination,
      :departure_date,
      :return_date,
      :passengers,
      :cabin_class
    )
  end
end
