class ExercisesController < ApplicationController
  before_action :resume_session

  def index
    @exercises = Exercise.all
  end

  def show
    @exercise = Exercise.find(params[:id])
  end

  def submit
    @exercise = Exercise.find(params[:id])
    user_answers = params[:answers] || {}
    
    # Calculate score
    correct_count = 0
    total_questions = @exercise.questions.length
    
    @exercise.questions.each_with_index do |question, index|
      if user_answers[index.to_s] == question["correct_answer"]
        correct_count += 1
      end
    end
    
    score = (correct_count.to_f / total_questions * 100).round(2)
    
    # Store results in session
    session[:exercise_result] = {
      exercise_id: @exercise.id,
      score: score,
      correct_count: correct_count,
      total_questions: total_questions,
      user_answers: user_answers
    }
    
    redirect_to result_exercise_path(@exercise)
  end
  
  def result
    @exercise = Exercise.find(params[:id])
    result_data = session[:exercise_result]
    
    if result_data && result_data["exercise_id"] == @exercise.id
      @score = result_data["score"]
      @correct_count = result_data["correct_count"]
      @total_questions = result_data["total_questions"]
      @user_answers = result_data["user_answers"] || {}
    else
      redirect_to exercise_path(@exercise), alert: "Please complete the exercise first."
    end
  end
end
