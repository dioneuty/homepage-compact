Rails.application.routes.draw do
  # Define your application routes per the DSL in https://guides.rubyonrails.org/routing.html

  # 로드밸런서·업타임: 부팅 시 예외 없으면 200
  get "up" => "rails/health#show", as: :rails_health_check

  # PWA manifest / service-worker — app/views/pwa/* 템플릿은 있으나 라우트·레이아웃 링크는 비활성
  # get "manifest" => "rails/pwa#manifest", as: :pwa_manifest
  # get "service-worker" => "rails/pwa#service_worker", as: :pwa_service_worker

  root "home#index"

  # 코인 시세(외부 API, 읽기 전용)
  get "coin_prices", to: "coin_prices#index", as: :coin_prices

  # 익명 게시판 — 댓글은 create만 중첩
  resources :board_posts do
    resources :board_comments, only: [ :create ]
  end

  # 블로그 — 댓글은 create만 중첩
  resources :blog_posts do
    resources :blog_comments, only: [ :create ]
  end

  # 유튜브: 상세(show) 없음 — 일괄 등록·무효 영상 정리는 collection
  resources :youtube_videos, except: :show do
    collection do
      get :bulk_new
      post :bulk_create
      post :cleanup_invalid
    end
  end

  # 갤러리 — 일괄 업로드는 collection
  resources :gallery_photos do
    collection do
      get :bulk_new
      post :bulk_create
    end
  end
end
