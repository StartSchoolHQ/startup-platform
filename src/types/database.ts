export type Json =
  | string
  | number
  | boolean
  | null
  | { [key: string]: Json | undefined }
  | Json[];

export type Database = {
  // Allows to automatically instantiate createClient with right options
  // instead of createClient<Database, { PostgrestVersion: 'XX' }>(URL, KEY)
  __InternalSupabase: {
    PostgrestVersion: "13.0.5";
  };
  public: {
    Tables: {
      achievements: {
        Row: {
          active: boolean | null;
          always_unlocked: boolean;
          color_theme: string | null;
          context: Database["public"]["Enums"]["task_context_type"];
          created_at: string | null;
          description: string | null;
          icon: string | null;
          id: string;
          name: string;
          points_reward: number | null;
          sort_order: number | null;
          stage_number: number | null;
          xp_reward: number | null;
        };
        ComputedFields: never;
        Insert: {
          active?: boolean | null;
          always_unlocked?: boolean;
          color_theme?: string | null;
          context?: Database["public"]["Enums"]["task_context_type"];
          created_at?: string | null;
          description?: string | null;
          icon?: string | null;
          id?: string;
          name: string;
          points_reward?: number | null;
          sort_order?: number | null;
          stage_number?: number | null;
          xp_reward?: number | null;
        };
        Update: {
          active?: boolean | null;
          always_unlocked?: boolean;
          color_theme?: string | null;
          context?: Database["public"]["Enums"]["task_context_type"];
          created_at?: string | null;
          description?: string | null;
          icon?: string | null;
          id?: string;
          name?: string;
          points_reward?: number | null;
          sort_order?: number | null;
          stage_number?: number | null;
          xp_reward?: number | null;
        };
        Relationships: [];
      };
      ai_task_reviews: {
        Row: {
          attempt: number;
          claimed_at: string | null;
          confidence: number | null;
          cost_usd: number | null;
          created_at: string;
          criteria_results: Json | null;
          criteria_snapshot: NonNullable<Json>;
          decided_by: string | null;
          decision: boolean | null;
          error: string | null;
          evidence_manifest: Json | null;
          feedback: string | null;
          finished_at: string | null;
          id: string;
          input_tokens: number | null;
          model: string | null;
          output_tokens: number | null;
          progress_id: string;
          prompt_version: string | null;
          raw_response: Json | null;
          reject_reason: string | null;
          retry_count: number;
          stage: string | null;
          started_at: string | null;
          status: string;
          submission_snapshot: NonNullable<Json>;
          task_id: string;
          updated_at: string;
          user_id: string;
        };
        ComputedFields: never;
        Insert: {
          attempt: number;
          claimed_at?: string | null;
          confidence?: number | null;
          cost_usd?: number | null;
          created_at?: string;
          criteria_results?: Json | null;
          criteria_snapshot: NonNullable<Json>;
          decided_by?: string | null;
          decision?: boolean | null;
          error?: string | null;
          evidence_manifest?: Json | null;
          feedback?: string | null;
          finished_at?: string | null;
          id?: string;
          input_tokens?: number | null;
          model?: string | null;
          output_tokens?: number | null;
          progress_id: string;
          prompt_version?: string | null;
          raw_response?: Json | null;
          reject_reason?: string | null;
          retry_count?: number;
          stage?: string | null;
          started_at?: string | null;
          status?: string;
          submission_snapshot: NonNullable<Json>;
          task_id: string;
          updated_at?: string;
          user_id: string;
        };
        Update: {
          attempt?: number;
          claimed_at?: string | null;
          confidence?: number | null;
          cost_usd?: number | null;
          created_at?: string;
          criteria_results?: Json | null;
          criteria_snapshot?: NonNullable<Json>;
          decided_by?: string | null;
          decision?: boolean | null;
          error?: string | null;
          evidence_manifest?: Json | null;
          feedback?: string | null;
          finished_at?: string | null;
          id?: string;
          input_tokens?: number | null;
          model?: string | null;
          output_tokens?: number | null;
          progress_id?: string;
          prompt_version?: string | null;
          raw_response?: Json | null;
          reject_reason?: string | null;
          retry_count?: number;
          stage?: string | null;
          started_at?: string | null;
          status?: string;
          submission_snapshot?: NonNullable<Json>;
          task_id?: string;
          updated_at?: string;
          user_id?: string;
        };
        Relationships: [
          {
            foreignKeyName: "ai_task_reviews_progress_id_fkey";
            columns: ["progress_id"];
            isOneToOne: false;
            referencedRelation: "task_progress";
            referencedColumns: ["id"];
          },
          {
            foreignKeyName: "ai_task_reviews_task_id_fkey";
            columns: ["task_id"];
            isOneToOne: false;
            referencedRelation: "tasks";
            referencedColumns: ["id"];
          },
          {
            foreignKeyName: "ai_task_reviews_user_id_fkey";
            columns: ["user_id"];
            isOneToOne: false;
            referencedRelation: "users";
            referencedColumns: ["id"];
          },
        ];
      };
      analytics_dismissals: {
        Row: {
          admin_id: string | null;
          created_at: string;
          id: string;
          note: string | null;
          until: string;
          user_id: string;
        };
        ComputedFields: never;
        Insert: {
          admin_id?: string | null;
          created_at?: string;
          id?: string;
          note?: string | null;
          until: string;
          user_id: string;
        };
        Update: {
          admin_id?: string | null;
          created_at?: string;
          id?: string;
          note?: string | null;
          until?: string;
          user_id?: string;
        };
        Relationships: [
          {
            foreignKeyName: "analytics_dismissals_admin_id_fkey";
            columns: ["admin_id"];
            isOneToOne: false;
            referencedRelation: "users";
            referencedColumns: ["id"];
          },
          {
            foreignKeyName: "analytics_dismissals_user_id_fkey";
            columns: ["user_id"];
            isOneToOne: false;
            referencedRelation: "users";
            referencedColumns: ["id"];
          },
        ];
      };
      assistant_messages: {
        Row: {
          cache_write_tokens: number | null;
          cached_tokens: number | null;
          content: string;
          cost_usd: number | null;
          created_at: string;
          flagged_message_id: string | null;
          id: string;
          input_tokens: number | null;
          model: string | null;
          output_tokens: number | null;
          prompt_version: string | null;
          role: string;
          thread_id: string;
          user_id: string;
        };
        ComputedFields: never;
        Insert: {
          cache_write_tokens?: number | null;
          cached_tokens?: number | null;
          content: string;
          cost_usd?: number | null;
          created_at?: string;
          flagged_message_id?: string | null;
          id?: string;
          input_tokens?: number | null;
          model?: string | null;
          output_tokens?: number | null;
          prompt_version?: string | null;
          role: string;
          thread_id: string;
          user_id: string;
        };
        Update: {
          cache_write_tokens?: number | null;
          cached_tokens?: number | null;
          content?: string;
          cost_usd?: number | null;
          created_at?: string;
          flagged_message_id?: string | null;
          id?: string;
          input_tokens?: number | null;
          model?: string | null;
          output_tokens?: number | null;
          prompt_version?: string | null;
          role?: string;
          thread_id?: string;
          user_id?: string;
        };
        Relationships: [
          {
            foreignKeyName: "assistant_messages_flagged_message_id_fkey";
            columns: ["flagged_message_id"];
            isOneToOne: false;
            referencedRelation: "assistant_messages";
            referencedColumns: ["id"];
          },
          {
            foreignKeyName: "assistant_messages_thread_id_fkey";
            columns: ["thread_id"];
            isOneToOne: false;
            referencedRelation: "assistant_threads";
            referencedColumns: ["id"];
          },
          {
            foreignKeyName: "assistant_messages_user_id_fkey";
            columns: ["user_id"];
            isOneToOne: false;
            referencedRelation: "users";
            referencedColumns: ["id"];
          },
        ];
      };
      assistant_threads: {
        Row: {
          created_at: string;
          id: string;
          page_context: NonNullable<Json>;
          title: string;
          updated_at: string;
          user_id: string;
        };
        ComputedFields: never;
        Insert: {
          created_at?: string;
          id?: string;
          page_context?: NonNullable<Json>;
          title: string;
          updated_at?: string;
          user_id: string;
        };
        Update: {
          created_at?: string;
          id?: string;
          page_context?: NonNullable<Json>;
          title?: string;
          updated_at?: string;
          user_id?: string;
        };
        Relationships: [
          {
            foreignKeyName: "assistant_threads_user_id_fkey";
            columns: ["user_id"];
            isOneToOne: false;
            referencedRelation: "users";
            referencedColumns: ["id"];
          },
        ];
      };
      audit_log: {
        Row: {
          action: string;
          changed_by_user_id: string | null;
          changed_fields: string[] | null;
          created_at: string;
          id: string;
          new_data: Json | null;
          old_data: Json | null;
          record_id: string;
          table_name: string;
        };
        ComputedFields: never;
        Insert: {
          action: string;
          changed_by_user_id?: string | null;
          changed_fields?: string[] | null;
          created_at?: string;
          id?: string;
          new_data?: Json | null;
          old_data?: Json | null;
          record_id: string;
          table_name: string;
        };
        Update: {
          action?: string;
          changed_by_user_id?: string | null;
          changed_fields?: string[] | null;
          created_at?: string;
          id?: string;
          new_data?: Json | null;
          old_data?: Json | null;
          record_id?: string;
          table_name?: string;
        };
        Relationships: [];
      };
      client_meetings: {
        Row: {
          call_type: string | null;
          cancelled_at: string | null;
          client_name: string;
          client_type: string | null;
          completed_at: string | null;
          created_at: string | null;
          deleted_at: string | null;
          how_it_went: string | null;
          id: string;
          meeting_data: Json | null;
          meeting_date: string | null;
          new_things_learned: string | null;
          responsible_user_id: string;
          status: string | null;
          team_id: string;
          updated_at: string | null;
        };
        ComputedFields: never;
        Insert: {
          call_type?: string | null;
          cancelled_at?: string | null;
          client_name: string;
          client_type?: string | null;
          completed_at?: string | null;
          created_at?: string | null;
          deleted_at?: string | null;
          how_it_went?: string | null;
          id?: string;
          meeting_data?: Json | null;
          meeting_date?: string | null;
          new_things_learned?: string | null;
          responsible_user_id: string;
          status?: string | null;
          team_id: string;
          updated_at?: string | null;
        };
        Update: {
          call_type?: string | null;
          cancelled_at?: string | null;
          client_name?: string;
          client_type?: string | null;
          completed_at?: string | null;
          created_at?: string | null;
          deleted_at?: string | null;
          how_it_went?: string | null;
          id?: string;
          meeting_data?: Json | null;
          meeting_date?: string | null;
          new_things_learned?: string | null;
          responsible_user_id?: string;
          status?: string | null;
          team_id?: string;
          updated_at?: string | null;
        };
        Relationships: [
          {
            foreignKeyName: "client_meetings_responsible_user_id_fkey1";
            columns: ["responsible_user_id"];
            isOneToOne: false;
            referencedRelation: "users";
            referencedColumns: ["id"];
          },
          {
            foreignKeyName: "client_meetings_team_id_fkey1";
            columns: ["team_id"];
            isOneToOne: false;
            referencedRelation: "teams";
            referencedColumns: ["id"];
          },
        ];
      };
      diploma_batches: {
        Row: {
          admission_date: string | null;
          closed_at: string | null;
          completion_date: string | null;
          created_at: string;
          id: string;
          name: string;
          next_seq: number;
          number_prefix: string;
        };
        ComputedFields: never;
        Insert: {
          admission_date?: string | null;
          closed_at?: string | null;
          completion_date?: string | null;
          created_at?: string;
          id?: string;
          name: string;
          next_seq?: number;
          number_prefix: string;
        };
        Update: {
          admission_date?: string | null;
          closed_at?: string | null;
          completion_date?: string | null;
          created_at?: string;
          id?: string;
          name?: string;
          next_seq?: number;
          number_prefix?: string;
        };
        Relationships: [];
      };
      diplomas: {
        Row: {
          batch_id: string;
          diploma_number: string;
          diploma_type: string;
          id: string;
          issued_at: string;
          issued_by: string;
          snapshot: NonNullable<Json>;
          status: string;
          storage_path: string;
          user_id: string;
        };
        ComputedFields: never;
        Insert: {
          batch_id: string;
          diploma_number: string;
          diploma_type: string;
          id?: string;
          issued_at?: string;
          issued_by: string;
          snapshot: NonNullable<Json>;
          status?: string;
          storage_path: string;
          user_id: string;
        };
        Update: {
          batch_id?: string;
          diploma_number?: string;
          diploma_type?: string;
          id?: string;
          issued_at?: string;
          issued_by?: string;
          snapshot?: NonNullable<Json>;
          status?: string;
          storage_path?: string;
          user_id?: string;
        };
        Relationships: [
          {
            foreignKeyName: "diplomas_batch_id_fkey";
            columns: ["batch_id"];
            isOneToOne: false;
            referencedRelation: "diploma_batches";
            referencedColumns: ["id"];
          },
          {
            foreignKeyName: "diplomas_issued_by_fkey";
            columns: ["issued_by"];
            isOneToOne: false;
            referencedRelation: "users";
            referencedColumns: ["id"];
          },
          {
            foreignKeyName: "diplomas_user_id_fkey";
            columns: ["user_id"];
            isOneToOne: false;
            referencedRelation: "users";
            referencedColumns: ["id"];
          },
        ];
      };
      founder_profiles: {
        Row: {
          background_lean: string;
          background_reason: string;
          bio_energizes: string;
          bio_gaps: string;
          bio_skills: string;
          card_version: number;
          created_at: string;
          hours_per_week: string | null;
          updated_at: string;
          user_id: string;
          work_place: string | null;
        };
        ComputedFields: never;
        Insert: {
          background_lean: string;
          background_reason: string;
          bio_energizes: string;
          bio_gaps: string;
          bio_skills: string;
          card_version?: number;
          created_at?: string;
          hours_per_week?: string | null;
          updated_at?: string;
          user_id: string;
          work_place?: string | null;
        };
        Update: {
          background_lean?: string;
          background_reason?: string;
          bio_energizes?: string;
          bio_gaps?: string;
          bio_skills?: string;
          card_version?: number;
          created_at?: string;
          hours_per_week?: string | null;
          updated_at?: string;
          user_id?: string;
          work_place?: string | null;
        };
        Relationships: [
          {
            foreignKeyName: "founder_profiles_user_id_fkey";
            columns: ["user_id"];
            isOneToOne: true;
            referencedRelation: "users";
            referencedColumns: ["id"];
          },
        ];
      };
      janis_reset_backup_20261127: {
        Row: {
          backed_up_at: string;
          row_data: NonNullable<Json>;
          tbl: string;
        };
        ComputedFields: never;
        Insert: {
          backed_up_at?: string;
          row_data: NonNullable<Json>;
          tbl: string;
        };
        Update: {
          backed_up_at?: string;
          row_data?: NonNullable<Json>;
          tbl?: string;
        };
        Relationships: [];
      };
      leaderboard_snapshots: {
        Row: {
          achievements_count: number;
          created_at: string | null;
          id: string;
          rank_position: number | null;
          tasks_completed: number;
          total_points: number;
          total_xp: number;
          user_id: string;
          week_number: number;
          week_year: number;
        };
        ComputedFields: never;
        Insert: {
          achievements_count?: number;
          created_at?: string | null;
          id?: string;
          rank_position?: number | null;
          tasks_completed?: number;
          total_points?: number;
          total_xp?: number;
          user_id: string;
          week_number: number;
          week_year: number;
        };
        Update: {
          achievements_count?: number;
          created_at?: string | null;
          id?: string;
          rank_position?: number | null;
          tasks_completed?: number;
          total_points?: number;
          total_xp?: number;
          user_id?: string;
          week_number?: number;
          week_year?: number;
        };
        Relationships: [
          {
            foreignKeyName: "leaderboard_snapshots_user_id_fkey";
            columns: ["user_id"];
            isOneToOne: false;
            referencedRelation: "users";
            referencedColumns: ["id"];
          },
        ];
      };
      notifications: {
        Row: {
          created_at: string | null;
          data: Json | null;
          id: string;
          message: string | null;
          read_at: string | null;
          title: string;
          type: string;
          user_id: string;
        };
        ComputedFields: never;
        Insert: {
          created_at?: string | null;
          data?: Json | null;
          id?: string;
          message?: string | null;
          read_at?: string | null;
          title: string;
          type: string;
          user_id: string;
        };
        Update: {
          created_at?: string | null;
          data?: Json | null;
          id?: string;
          message?: string | null;
          read_at?: string | null;
          title?: string;
          type?: string;
          user_id?: string;
        };
        Relationships: [
          {
            foreignKeyName: "notifications_user_id_fkey";
            columns: ["user_id"];
            isOneToOne: false;
            referencedRelation: "users";
            referencedColumns: ["id"];
          },
        ];
      };
      platform_settings: {
        Row: {
          key: string;
          updated_at: string;
          updated_by: string | null;
          value: NonNullable<Json>;
        };
        ComputedFields: never;
        Insert: {
          key: string;
          updated_at?: string;
          updated_by?: string | null;
          value: NonNullable<Json>;
        };
        Update: {
          key?: string;
          updated_at?: string;
          updated_by?: string | null;
          value?: NonNullable<Json>;
        };
        Relationships: [];
      };
      qwasar_progress: {
        Row: {
          cohort: string | null;
          id: string;
          percent: number | null;
          qwasar_login: string;
          qwasar_status: string | null;
          synced_at: string;
          track: string;
        };
        ComputedFields: never;
        Insert: {
          cohort?: string | null;
          id?: string;
          percent?: number | null;
          qwasar_login: string;
          qwasar_status?: string | null;
          synced_at?: string;
          track: string;
        };
        Update: {
          cohort?: string | null;
          id?: string;
          percent?: number | null;
          qwasar_login?: string;
          qwasar_status?: string | null;
          synced_at?: string;
          track?: string;
        };
        Relationships: [];
      };
      qwasar_tracks: {
        Row: {
          csv_column: string;
          description: string | null;
          display_name: string;
          id: string;
          is_active: boolean;
          sort_order: number;
          weeks: number | null;
        };
        ComputedFields: never;
        Insert: {
          csv_column: string;
          description?: string | null;
          display_name: string;
          id?: string;
          is_active?: boolean;
          sort_order?: number;
          weeks?: number | null;
        };
        Update: {
          csv_column?: string;
          description?: string | null;
          display_name?: string;
          id?: string;
          is_active?: boolean;
          sort_order?: number;
          weeks?: number | null;
        };
        Relationships: [];
      };
      reading_criteria_backup_20261016: {
        Row: {
          id: string | null;
          peer_review_criteria: Json | null;
          template_code: string | null;
          updated_at: string | null;
        };
        ComputedFields: never;
        Insert: {
          id?: string | null;
          peer_review_criteria?: Json | null;
          template_code?: string | null;
          updated_at?: string | null;
        };
        Update: {
          id?: string | null;
          peer_review_criteria?: Json | null;
          template_code?: string | null;
          updated_at?: string | null;
        };
        Relationships: [];
      };
      revenue_streams: {
        Row: {
          created_at: string | null;
          ended_at: string | null;
          id: string;
          mrr_amount: number | null;
          product_name: string;
          started_at: string | null;
          team_id: string | null;
          type: Database["public"]["Enums"]["revenue_type"];
          user_id: string | null;
          verified: boolean | null;
        };
        ComputedFields: never;
        Insert: {
          created_at?: string | null;
          ended_at?: string | null;
          id?: string;
          mrr_amount?: number | null;
          product_name: string;
          started_at?: string | null;
          team_id?: string | null;
          type: Database["public"]["Enums"]["revenue_type"];
          user_id?: string | null;
          verified?: boolean | null;
        };
        Update: {
          created_at?: string | null;
          ended_at?: string | null;
          id?: string;
          mrr_amount?: number | null;
          product_name?: string;
          started_at?: string | null;
          team_id?: string | null;
          type?: Database["public"]["Enums"]["revenue_type"];
          user_id?: string | null;
          verified?: boolean | null;
        };
        Relationships: [
          {
            foreignKeyName: "revenue_streams_team_id_fkey";
            columns: ["team_id"];
            isOneToOne: false;
            referencedRelation: "teams";
            referencedColumns: ["id"];
          },
          {
            foreignKeyName: "revenue_streams_user_id_fkey";
            columns: ["user_id"];
            isOneToOne: false;
            referencedRelation: "users";
            referencedColumns: ["id"];
          },
        ];
      };
      scholarship_agreement_events: {
        Row: {
          agreement_id: string;
          event_type: Database["public"]["Enums"]["scholarship_event_type"];
          id: string;
          occurred_at: string;
          payload: Json | null;
        };
        ComputedFields: never;
        Insert: {
          agreement_id: string;
          event_type: Database["public"]["Enums"]["scholarship_event_type"];
          id?: string;
          occurred_at?: string;
          payload?: Json | null;
        };
        Update: {
          agreement_id?: string;
          event_type?: Database["public"]["Enums"]["scholarship_event_type"];
          id?: string;
          occurred_at?: string;
          payload?: Json | null;
        };
        Relationships: [
          {
            foreignKeyName: "scholarship_agreement_events_agreement_id_fkey";
            columns: ["agreement_id"];
            isOneToOne: false;
            referencedRelation: "scholarship_agreements";
            referencedColumns: ["id"];
          },
        ];
      };
      scholarship_agreements: {
        Row: {
          agreement_type: Database["public"]["Enums"]["scholarship_agreement_type"];
          archived_at: string | null;
          callback_ref: string | null;
          created_at: string;
          dokobit_auth_token: string | null;
          dokobit_batch_token: string | null;
          dokobit_school_signer_token: string | null;
          dokobit_signer_token: string | null;
          dokobit_signing_token: string | null;
          expires_at: string;
          id: string;
          identity_verified_at: string | null;
          language: Database["public"]["Enums"]["scholarship_agreement_language"];
          recipient_address: string | null;
          recipient_birthdate: string | null;
          recipient_email: string | null;
          recipient_phone: string | null;
          school_signed_at: string | null;
          signed_doc_path: string | null;
          signer_country_code: string | null;
          signer_name: string | null;
          signer_personal_code: string | null;
          signer_surname: string | null;
          status: Database["public"]["Enums"]["scholarship_agreement_status"];
          status_reason: string | null;
          student_signed_at: string | null;
          unsigned_pdf_path: string | null;
          updated_at: string;
        };
        ComputedFields: never;
        Insert: {
          agreement_type: Database["public"]["Enums"]["scholarship_agreement_type"];
          archived_at?: string | null;
          callback_ref?: string | null;
          created_at?: string;
          dokobit_auth_token?: string | null;
          dokobit_batch_token?: string | null;
          dokobit_school_signer_token?: string | null;
          dokobit_signer_token?: string | null;
          dokobit_signing_token?: string | null;
          expires_at: string;
          id?: string;
          identity_verified_at?: string | null;
          language?: Database["public"]["Enums"]["scholarship_agreement_language"];
          recipient_address?: string | null;
          recipient_birthdate?: string | null;
          recipient_email?: string | null;
          recipient_phone?: string | null;
          school_signed_at?: string | null;
          signed_doc_path?: string | null;
          signer_country_code?: string | null;
          signer_name?: string | null;
          signer_personal_code?: string | null;
          signer_surname?: string | null;
          status?: Database["public"]["Enums"]["scholarship_agreement_status"];
          status_reason?: string | null;
          student_signed_at?: string | null;
          unsigned_pdf_path?: string | null;
          updated_at?: string;
        };
        Update: {
          agreement_type?: Database["public"]["Enums"]["scholarship_agreement_type"];
          archived_at?: string | null;
          callback_ref?: string | null;
          created_at?: string;
          dokobit_auth_token?: string | null;
          dokobit_batch_token?: string | null;
          dokobit_school_signer_token?: string | null;
          dokobit_signer_token?: string | null;
          dokobit_signing_token?: string | null;
          expires_at?: string;
          id?: string;
          identity_verified_at?: string | null;
          language?: Database["public"]["Enums"]["scholarship_agreement_language"];
          recipient_address?: string | null;
          recipient_birthdate?: string | null;
          recipient_email?: string | null;
          recipient_phone?: string | null;
          school_signed_at?: string | null;
          signed_doc_path?: string | null;
          signer_country_code?: string | null;
          signer_name?: string | null;
          signer_personal_code?: string | null;
          signer_surname?: string | null;
          status?: Database["public"]["Enums"]["scholarship_agreement_status"];
          status_reason?: string | null;
          student_signed_at?: string | null;
          unsigned_pdf_path?: string | null;
          updated_at?: string;
        };
        Relationships: [];
      };
      solo_report_week_restamp_backup_20261102: {
        Row: {
          backed_up_at: string | null;
          id: string | null;
          note: string | null;
          updated_at: string | null;
          user_id: string | null;
          week_end_date: string | null;
          week_number: number | null;
          week_start_date: string | null;
          week_year: number | null;
        };
        ComputedFields: never;
        Insert: {
          backed_up_at?: string | null;
          id?: string | null;
          note?: string | null;
          updated_at?: string | null;
          user_id?: string | null;
          week_end_date?: string | null;
          week_number?: number | null;
          week_start_date?: string | null;
          week_year?: number | null;
        };
        Update: {
          backed_up_at?: string | null;
          id?: string | null;
          note?: string | null;
          updated_at?: string | null;
          user_id?: string | null;
          week_end_date?: string | null;
          week_number?: number | null;
          week_start_date?: string | null;
          week_year?: number | null;
        };
        Relationships: [];
      };
      solo_review_criteria_backup_20261202: {
        Row: {
          id: string | null;
          peer_review_criteria: Json | null;
          review_instructions: string | null;
          template_code: string | null;
          updated_at: string | null;
        };
        ComputedFields: never;
        Insert: {
          id?: string | null;
          peer_review_criteria?: Json | null;
          review_instructions?: string | null;
          template_code?: string | null;
          updated_at?: string | null;
        };
        Update: {
          id?: string | null;
          peer_review_criteria?: Json | null;
          review_instructions?: string | null;
          template_code?: string | null;
          updated_at?: string | null;
        };
        Relationships: [];
      };
      submitted_at_backfill_20261029: {
        Row: {
          id: string;
        };
        ComputedFields: never;
        Insert: {
          id: string;
        };
        Update: {
          id?: string;
        };
        Relationships: [
          {
            foreignKeyName: "submitted_at_backfill_20261029_id_fkey";
            columns: ["id"];
            isOneToOne: true;
            referencedRelation: "task_progress";
            referencedColumns: ["id"];
          },
        ];
      };
      support_rate_limits: {
        Row: {
          created_at: string;
          last_submission_at: string;
          updated_at: string;
          user_id: string;
        };
        ComputedFields: never;
        Insert: {
          created_at?: string;
          last_submission_at?: string;
          updated_at?: string;
          user_id: string;
        };
        Update: {
          created_at?: string;
          last_submission_at?: string;
          updated_at?: string;
          user_id?: string;
        };
        Relationships: [];
      };
      support_tickets: {
        Row: {
          admin_note: string | null;
          attachments: NonNullable<Json>;
          category: string;
          created_at: string;
          description: string;
          id: string;
          priority: string;
          resolved_at: string | null;
          resolved_by_user_id: string | null;
          status: string;
          title: string;
          updated_at: string;
          user_id: string;
        };
        ComputedFields: never;
        Insert: {
          admin_note?: string | null;
          attachments?: NonNullable<Json>;
          category: string;
          created_at?: string;
          description: string;
          id?: string;
          priority: string;
          resolved_at?: string | null;
          resolved_by_user_id?: string | null;
          status?: string;
          title: string;
          updated_at?: string;
          user_id: string;
        };
        Update: {
          admin_note?: string | null;
          attachments?: NonNullable<Json>;
          category?: string;
          created_at?: string;
          description?: string;
          id?: string;
          priority?: string;
          resolved_at?: string | null;
          resolved_by_user_id?: string | null;
          status?: string;
          title?: string;
          updated_at?: string;
          user_id?: string;
        };
        Relationships: [
          {
            foreignKeyName: "support_tickets_resolved_by_user_id_fkey";
            columns: ["resolved_by_user_id"];
            isOneToOne: false;
            referencedRelation: "users";
            referencedColumns: ["id"];
          },
          {
            foreignKeyName: "support_tickets_user_id_fkey";
            columns: ["user_id"];
            isOneToOne: false;
            referencedRelation: "users";
            referencedColumns: ["id"];
          },
        ];
      };
      task_edit_suggestions: {
        Row: {
          created_at: string;
          id: string;
          status: string;
          suggestion_text: string;
          task_id: string;
          task_title: string;
          updated_at: string;
          user_id: string;
        };
        ComputedFields: never;
        Insert: {
          created_at?: string;
          id?: string;
          status?: string;
          suggestion_text: string;
          task_id: string;
          task_title: string;
          updated_at?: string;
          user_id: string;
        };
        Update: {
          created_at?: string;
          id?: string;
          status?: string;
          suggestion_text?: string;
          task_id?: string;
          task_title?: string;
          updated_at?: string;
          user_id?: string;
        };
        Relationships: [
          {
            foreignKeyName: "task_edit_suggestions_task_id_fkey";
            columns: ["task_id"];
            isOneToOne: false;
            referencedRelation: "tasks";
            referencedColumns: ["id"];
          },
          {
            foreignKeyName: "task_edit_suggestions_user_id_fkey";
            columns: ["user_id"];
            isOneToOne: false;
            referencedRelation: "users";
            referencedColumns: ["id"];
          },
        ];
      };
      task_progress: {
        Row: {
          activity_type: string;
          assigned_at: string | null;
          assigned_by_user_id: string | null;
          assigned_to_user_id: string | null;
          cancelled_at: string | null;
          completed_at: string | null;
          context: Database["public"]["Enums"]["task_context_type"];
          created_at: string;
          id: string;
          last_completed_at: string | null;
          metadata: Json | null;
          next_available_at: string | null;
          peer_review_history: Json | null;
          points_awarded: number | null;
          review_feedback: string | null;
          reviewer_user_id: string | null;
          started_at: string | null;
          status: Database["public"]["Enums"]["task_status_type"];
          submission_data: Json | null;
          submission_history: Json | null;
          submission_notes: string | null;
          submission_url: string | null;
          submitted_at: string | null;
          task_id: string;
          team_id: string | null;
          updated_at: string;
          user_id: string | null;
        };
        ComputedFields: never;
        Insert: {
          activity_type: string;
          assigned_at?: string | null;
          assigned_by_user_id?: string | null;
          assigned_to_user_id?: string | null;
          cancelled_at?: string | null;
          completed_at?: string | null;
          context: Database["public"]["Enums"]["task_context_type"];
          created_at?: string;
          id?: string;
          last_completed_at?: string | null;
          metadata?: Json | null;
          next_available_at?: string | null;
          peer_review_history?: Json | null;
          points_awarded?: number | null;
          review_feedback?: string | null;
          reviewer_user_id?: string | null;
          started_at?: string | null;
          status?: Database["public"]["Enums"]["task_status_type"];
          submission_data?: Json | null;
          submission_history?: Json | null;
          submission_notes?: string | null;
          submission_url?: string | null;
          submitted_at?: string | null;
          task_id: string;
          team_id?: string | null;
          updated_at?: string;
          user_id?: string | null;
        };
        Update: {
          activity_type?: string;
          assigned_at?: string | null;
          assigned_by_user_id?: string | null;
          assigned_to_user_id?: string | null;
          cancelled_at?: string | null;
          completed_at?: string | null;
          context?: Database["public"]["Enums"]["task_context_type"];
          created_at?: string;
          id?: string;
          last_completed_at?: string | null;
          metadata?: Json | null;
          next_available_at?: string | null;
          peer_review_history?: Json | null;
          points_awarded?: number | null;
          review_feedback?: string | null;
          reviewer_user_id?: string | null;
          started_at?: string | null;
          status?: Database["public"]["Enums"]["task_status_type"];
          submission_data?: Json | null;
          submission_history?: Json | null;
          submission_notes?: string | null;
          submission_url?: string | null;
          submitted_at?: string | null;
          task_id?: string;
          team_id?: string | null;
          updated_at?: string;
          user_id?: string | null;
        };
        Relationships: [
          {
            foreignKeyName: "task_progress_reviewer_user_id_fkey_public";
            columns: ["reviewer_user_id"];
            isOneToOne: false;
            referencedRelation: "users";
            referencedColumns: ["id"];
          },
          {
            foreignKeyName: "task_progress_task_id_fkey";
            columns: ["task_id"];
            isOneToOne: false;
            referencedRelation: "tasks";
            referencedColumns: ["id"];
          },
          {
            foreignKeyName: "task_progress_team_id_fkey";
            columns: ["team_id"];
            isOneToOne: false;
            referencedRelation: "teams";
            referencedColumns: ["id"];
          },
        ];
      };
      task_review_secrets: {
        Row: {
          peer_review_criteria: NonNullable<Json>;
          review_instructions: string | null;
          task_id: string;
          updated_at: string;
        };
        ComputedFields: never;
        Insert: {
          peer_review_criteria?: NonNullable<Json>;
          review_instructions?: string | null;
          task_id: string;
          updated_at?: string;
        };
        Update: {
          peer_review_criteria?: NonNullable<Json>;
          review_instructions?: string | null;
          task_id?: string;
          updated_at?: string;
        };
        Relationships: [
          {
            foreignKeyName: "task_review_secrets_task_id_fkey";
            columns: ["task_id"];
            isOneToOne: true;
            referencedRelation: "tasks";
            referencedColumns: ["id"];
          },
        ];
      };
      task_submission_drafts: {
        Row: {
          created_at: string;
          draft: NonNullable<Json>;
          progress_id: string;
          updated_at: string;
          user_id: string;
        };
        ComputedFields: never;
        Insert: {
          created_at?: string;
          draft: NonNullable<Json>;
          progress_id: string;
          updated_at?: string;
          user_id: string;
        };
        Update: {
          created_at?: string;
          draft?: NonNullable<Json>;
          progress_id?: string;
          updated_at?: string;
          user_id?: string;
        };
        Relationships: [
          {
            foreignKeyName: "task_submission_drafts_progress_id_fkey";
            columns: ["progress_id"];
            isOneToOne: true;
            referencedRelation: "task_progress";
            referencedColumns: ["id"];
          },
          {
            foreignKeyName: "task_submission_drafts_user_id_fkey";
            columns: ["user_id"];
            isOneToOne: false;
            referencedRelation: "users";
            referencedColumns: ["id"];
          },
        ];
      };
      task_suggestions: {
        Row: {
          achievement_id: string;
          admin_note: string | null;
          created_at: string;
          description: string;
          id: string;
          reviewed_at: string | null;
          reviewed_by_user_id: string | null;
          status: string;
          title: string;
          updated_at: string;
          user_id: string;
        };
        ComputedFields: never;
        Insert: {
          achievement_id: string;
          admin_note?: string | null;
          created_at?: string;
          description: string;
          id?: string;
          reviewed_at?: string | null;
          reviewed_by_user_id?: string | null;
          status?: string;
          title: string;
          updated_at?: string;
          user_id: string;
        };
        Update: {
          achievement_id?: string;
          admin_note?: string | null;
          created_at?: string;
          description?: string;
          id?: string;
          reviewed_at?: string | null;
          reviewed_by_user_id?: string | null;
          status?: string;
          title?: string;
          updated_at?: string;
          user_id?: string;
        };
        Relationships: [
          {
            foreignKeyName: "task_suggestions_achievement_id_fkey";
            columns: ["achievement_id"];
            isOneToOne: false;
            referencedRelation: "achievements";
            referencedColumns: ["id"];
          },
          {
            foreignKeyName: "task_suggestions_reviewed_by_user_id_fkey";
            columns: ["reviewed_by_user_id"];
            isOneToOne: false;
            referencedRelation: "users";
            referencedColumns: ["id"];
          },
          {
            foreignKeyName: "task_suggestions_user_id_fkey";
            columns: ["user_id"];
            isOneToOne: false;
            referencedRelation: "users";
            referencedColumns: ["id"];
          },
        ];
      };
      tasks: {
        Row: {
          achievement_id: string | null;
          activity_type: string;
          base_points_reward: number | null;
          base_xp_reward: number | null;
          category: Database["public"]["Enums"]["task_category_type"] | null;
          cooldown_days: number | null;
          created_at: string | null;
          created_by_user_id: string | null;
          deliverables: string[] | null;
          description: string | null;
          detailed_instructions: string | null;
          difficulty_level: number | null;
          estimated_hours: number | null;
          id: string;
          is_active: boolean | null;
          is_confidential: boolean | null;
          is_mandatory: boolean;
          is_recurring: boolean | null;
          learning_objectives: string[] | null;
          metadata: Json | null;
          minimum_team_level: number | null;
          peer_review_criteria: Json | null;
          prerequisite_template_codes: string[] | null;
          priority: Database["public"]["Enums"]["task_priority_type"] | null;
          recurring_type: string | null;
          requires_review: boolean | null;
          resources: Json | null;
          retired_at: string | null;
          review_instructions: string | null;
          sort_order: number | null;
          submission_form_schema: Json | null;
          tags: string[] | null;
          template_code: string;
          tips_content: Json | null;
          title: string;
          updated_at: string | null;
        };
        ComputedFields: never;
        Insert: {
          achievement_id?: string | null;
          activity_type?: string;
          base_points_reward?: number | null;
          base_xp_reward?: number | null;
          category?: Database["public"]["Enums"]["task_category_type"] | null;
          cooldown_days?: number | null;
          created_at?: string | null;
          created_by_user_id?: string | null;
          deliverables?: string[] | null;
          description?: string | null;
          detailed_instructions?: string | null;
          difficulty_level?: number | null;
          estimated_hours?: number | null;
          id?: string;
          is_active?: boolean | null;
          is_confidential?: boolean | null;
          is_mandatory?: boolean;
          is_recurring?: boolean | null;
          learning_objectives?: string[] | null;
          metadata?: Json | null;
          minimum_team_level?: number | null;
          peer_review_criteria?: Json | null;
          prerequisite_template_codes?: string[] | null;
          priority?: Database["public"]["Enums"]["task_priority_type"] | null;
          recurring_type?: string | null;
          requires_review?: boolean | null;
          resources?: Json | null;
          retired_at?: string | null;
          review_instructions?: string | null;
          sort_order?: number | null;
          submission_form_schema?: Json | null;
          tags?: string[] | null;
          template_code: string;
          tips_content?: Json | null;
          title: string;
          updated_at?: string | null;
        };
        Update: {
          achievement_id?: string | null;
          activity_type?: string;
          base_points_reward?: number | null;
          base_xp_reward?: number | null;
          category?: Database["public"]["Enums"]["task_category_type"] | null;
          cooldown_days?: number | null;
          created_at?: string | null;
          created_by_user_id?: string | null;
          deliverables?: string[] | null;
          description?: string | null;
          detailed_instructions?: string | null;
          difficulty_level?: number | null;
          estimated_hours?: number | null;
          id?: string;
          is_active?: boolean | null;
          is_confidential?: boolean | null;
          is_mandatory?: boolean;
          is_recurring?: boolean | null;
          learning_objectives?: string[] | null;
          metadata?: Json | null;
          minimum_team_level?: number | null;
          peer_review_criteria?: Json | null;
          prerequisite_template_codes?: string[] | null;
          priority?: Database["public"]["Enums"]["task_priority_type"] | null;
          recurring_type?: string | null;
          requires_review?: boolean | null;
          resources?: Json | null;
          retired_at?: string | null;
          review_instructions?: string | null;
          sort_order?: number | null;
          submission_form_schema?: Json | null;
          tags?: string[] | null;
          template_code?: string;
          tips_content?: Json | null;
          title?: string;
          updated_at?: string | null;
        };
        Relationships: [
          {
            foreignKeyName: "tasks_achievement_id_fkey1";
            columns: ["achievement_id"];
            isOneToOne: false;
            referencedRelation: "achievements";
            referencedColumns: ["id"];
          },
          {
            foreignKeyName: "tasks_created_by_user_id_fkey";
            columns: ["created_by_user_id"];
            isOneToOne: false;
            referencedRelation: "users";
            referencedColumns: ["id"];
          },
        ];
      };
      team_achievements: {
        Row: {
          achievement_id: string;
          completed_at: string;
          created_at: string;
          id: string;
          points_awarded: number;
          team_id: string;
          xp_awarded: number;
        };
        ComputedFields: never;
        Insert: {
          achievement_id: string;
          completed_at?: string;
          created_at?: string;
          id?: string;
          points_awarded?: number;
          team_id: string;
          xp_awarded?: number;
        };
        Update: {
          achievement_id?: string;
          completed_at?: string;
          created_at?: string;
          id?: string;
          points_awarded?: number;
          team_id?: string;
          xp_awarded?: number;
        };
        Relationships: [
          {
            foreignKeyName: "team_achievements_achievement_id_fkey";
            columns: ["achievement_id"];
            isOneToOne: false;
            referencedRelation: "achievements";
            referencedColumns: ["id"];
          },
          {
            foreignKeyName: "team_achievements_team_id_fkey";
            columns: ["team_id"];
            isOneToOne: false;
            referencedRelation: "teams";
            referencedColumns: ["id"];
          },
        ];
      };
      team_invitations: {
        Row: {
          created_at: string | null;
          id: string;
          invited_by_user_id: string;
          invited_user_id: string;
          responded_at: string | null;
          role: Database["public"]["Enums"]["team_role_type"] | null;
          status: string | null;
          team_id: string;
        };
        ComputedFields: never;
        Insert: {
          created_at?: string | null;
          id?: string;
          invited_by_user_id: string;
          invited_user_id: string;
          responded_at?: string | null;
          role?: Database["public"]["Enums"]["team_role_type"] | null;
          status?: string | null;
          team_id: string;
        };
        Update: {
          created_at?: string | null;
          id?: string;
          invited_by_user_id?: string;
          invited_user_id?: string;
          responded_at?: string | null;
          role?: Database["public"]["Enums"]["team_role_type"] | null;
          status?: string | null;
          team_id?: string;
        };
        Relationships: [
          {
            foreignKeyName: "team_invitations_invited_by_user_id_fkey1";
            columns: ["invited_by_user_id"];
            isOneToOne: false;
            referencedRelation: "users";
            referencedColumns: ["id"];
          },
          {
            foreignKeyName: "team_invitations_invited_user_id_fkey1";
            columns: ["invited_user_id"];
            isOneToOne: false;
            referencedRelation: "users";
            referencedColumns: ["id"];
          },
          {
            foreignKeyName: "team_invitations_team_id_fkey1";
            columns: ["team_id"];
            isOneToOne: false;
            referencedRelation: "teams";
            referencedColumns: ["id"];
          },
        ];
      };
      team_leaderboard_snapshots: {
        Row: {
          created_at: string | null;
          id: string;
          meetings_count: number;
          member_count: number;
          rank_position: number | null;
          tasks_completed: number;
          team_id: string;
          total_points: number;
          total_xp: number;
          week_number: number;
          week_year: number;
        };
        ComputedFields: never;
        Insert: {
          created_at?: string | null;
          id?: string;
          meetings_count?: number;
          member_count?: number;
          rank_position?: number | null;
          tasks_completed?: number;
          team_id: string;
          total_points?: number;
          total_xp?: number;
          week_number: number;
          week_year: number;
        };
        Update: {
          created_at?: string | null;
          id?: string;
          meetings_count?: number;
          member_count?: number;
          rank_position?: number | null;
          tasks_completed?: number;
          team_id?: string;
          total_points?: number;
          total_xp?: number;
          week_number?: number;
          week_year?: number;
        };
        Relationships: [
          {
            foreignKeyName: "team_leaderboard_snapshots_team_id_fkey";
            columns: ["team_id"];
            isOneToOne: false;
            referencedRelation: "teams";
            referencedColumns: ["id"];
          },
        ];
      };
      team_members: {
        Row: {
          id: string;
          joined_at: string | null;
          left_at: string | null;
          team_id: string;
          team_role: Database["public"]["Enums"]["team_role_type"] | null;
          user_id: string;
        };
        ComputedFields: never;
        Insert: {
          id?: string;
          joined_at?: string | null;
          left_at?: string | null;
          team_id: string;
          team_role?: Database["public"]["Enums"]["team_role_type"] | null;
          user_id: string;
        };
        Update: {
          id?: string;
          joined_at?: string | null;
          left_at?: string | null;
          team_id?: string;
          team_role?: Database["public"]["Enums"]["team_role_type"] | null;
          user_id?: string;
        };
        Relationships: [
          {
            foreignKeyName: "team_members_team_id_fkey";
            columns: ["team_id"];
            isOneToOne: false;
            referencedRelation: "teams";
            referencedColumns: ["id"];
          },
          {
            foreignKeyName: "team_members_user_id_fkey";
            columns: ["user_id"];
            isOneToOne: false;
            referencedRelation: "users";
            referencedColumns: ["id"];
          },
        ];
      };
      team_strikes: {
        Row: {
          created_at: string | null;
          description: string | null;
          explained_at: string | null;
          explained_by_user_id: string | null;
          explanation: string | null;
          id: string;
          points_penalty: number | null;
          rejected_at: string | null;
          rejected_by_user_id: string | null;
          rejection_reason: string | null;
          resolved_at: string | null;
          resolved_by_user_id: string | null;
          status: string | null;
          strike_type: string;
          team_id: string;
          title: string;
          updated_at: string | null;
          user_id: string | null;
          week_number: number | null;
          week_year: number | null;
          xp_penalty: number | null;
        };
        ComputedFields: never;
        Insert: {
          created_at?: string | null;
          description?: string | null;
          explained_at?: string | null;
          explained_by_user_id?: string | null;
          explanation?: string | null;
          id?: string;
          points_penalty?: number | null;
          rejected_at?: string | null;
          rejected_by_user_id?: string | null;
          rejection_reason?: string | null;
          resolved_at?: string | null;
          resolved_by_user_id?: string | null;
          status?: string | null;
          strike_type: string;
          team_id: string;
          title: string;
          updated_at?: string | null;
          user_id?: string | null;
          week_number?: number | null;
          week_year?: number | null;
          xp_penalty?: number | null;
        };
        Update: {
          created_at?: string | null;
          description?: string | null;
          explained_at?: string | null;
          explained_by_user_id?: string | null;
          explanation?: string | null;
          id?: string;
          points_penalty?: number | null;
          rejected_at?: string | null;
          rejected_by_user_id?: string | null;
          rejection_reason?: string | null;
          resolved_at?: string | null;
          resolved_by_user_id?: string | null;
          status?: string | null;
          strike_type?: string;
          team_id?: string;
          title?: string;
          updated_at?: string | null;
          user_id?: string | null;
          week_number?: number | null;
          week_year?: number | null;
          xp_penalty?: number | null;
        };
        Relationships: [
          {
            foreignKeyName: "team_strikes_explained_by_user_id_fkey1";
            columns: ["explained_by_user_id"];
            isOneToOne: false;
            referencedRelation: "users";
            referencedColumns: ["id"];
          },
          {
            foreignKeyName: "team_strikes_rejected_by_user_id_fkey";
            columns: ["rejected_by_user_id"];
            isOneToOne: false;
            referencedRelation: "users";
            referencedColumns: ["id"];
          },
          {
            foreignKeyName: "team_strikes_resolved_by_user_id_fkey1";
            columns: ["resolved_by_user_id"];
            isOneToOne: false;
            referencedRelation: "users";
            referencedColumns: ["id"];
          },
          {
            foreignKeyName: "team_strikes_team_id_fkey1";
            columns: ["team_id"];
            isOneToOne: false;
            referencedRelation: "teams";
            referencedColumns: ["id"];
          },
          {
            foreignKeyName: "team_strikes_user_id_fkey1";
            columns: ["user_id"];
            isOneToOne: false;
            referencedRelation: "users";
            referencedColumns: ["id"];
          },
        ];
      };
      team_task_criteria_backup_20261126: {
        Row: {
          id: string | null;
          peer_review_criteria: Json | null;
          template_code: string | null;
          updated_at: string | null;
        };
        ComputedFields: never;
        Insert: {
          id?: string | null;
          peer_review_criteria?: Json | null;
          template_code?: string | null;
          updated_at?: string | null;
        };
        Update: {
          id?: string | null;
          peer_review_criteria?: Json | null;
          template_code?: string | null;
          updated_at?: string | null;
        };
        Relationships: [];
      };
      team_tasks_retire_backup_20261229: {
        Row: {
          id: string;
          tbl: string;
        };
        ComputedFields: never;
        Insert: {
          id: string;
          tbl: string;
        };
        Update: {
          id?: string;
          tbl?: string;
        };
        Relationships: [];
      };
      teammate_match_runs: {
        Row: {
          cached_tokens: number | null;
          cost_usd: number | null;
          error: string | null;
          finished_at: string | null;
          input_tokens: number | null;
          model: string | null;
          output_tokens: number | null;
          pool_signature: string | null;
          prompt_version: string | null;
          runs_day: string | null;
          runs_today: number;
          started_at: string;
          status: string;
          user_id: string;
        };
        ComputedFields: never;
        Insert: {
          cached_tokens?: number | null;
          cost_usd?: number | null;
          error?: string | null;
          finished_at?: string | null;
          input_tokens?: number | null;
          model?: string | null;
          output_tokens?: number | null;
          pool_signature?: string | null;
          prompt_version?: string | null;
          runs_day?: string | null;
          runs_today?: number;
          started_at?: string;
          status: string;
          user_id: string;
        };
        Update: {
          cached_tokens?: number | null;
          cost_usd?: number | null;
          error?: string | null;
          finished_at?: string | null;
          input_tokens?: number | null;
          model?: string | null;
          output_tokens?: number | null;
          pool_signature?: string | null;
          prompt_version?: string | null;
          runs_day?: string | null;
          runs_today?: number;
          started_at?: string;
          status?: string;
          user_id?: string;
        };
        Relationships: [
          {
            foreignKeyName: "teammate_match_runs_user_id_fkey";
            columns: ["user_id"];
            isOneToOne: true;
            referencedRelation: "users";
            referencedColumns: ["id"];
          },
        ];
      };
      teammate_matches: {
        Row: {
          candidate_id: string;
          created_at: string;
          rank: number;
          reason: string;
          strength: string;
          user_id: string;
        };
        ComputedFields: never;
        Insert: {
          candidate_id: string;
          created_at?: string;
          rank: number;
          reason: string;
          strength: string;
          user_id: string;
        };
        Update: {
          candidate_id?: string;
          created_at?: string;
          rank?: number;
          reason?: string;
          strength?: string;
          user_id?: string;
        };
        Relationships: [
          {
            foreignKeyName: "teammate_matches_candidate_id_fkey";
            columns: ["candidate_id"];
            isOneToOne: false;
            referencedRelation: "users";
            referencedColumns: ["id"];
          },
          {
            foreignKeyName: "teammate_matches_user_id_fkey";
            columns: ["user_id"];
            isOneToOne: false;
            referencedRelation: "users";
            referencedColumns: ["id"];
          },
        ];
      };
      teams: {
        Row: {
          archived_at: string | null;
          batch_id: string | null;
          created_at: string | null;
          current_week: number | null;
          description: string | null;
          formation_cost: number | null;
          founder_id: string | null;
          id: string;
          logo_url: string | null;
          member_count: number | null;
          name: string;
          status: Database["public"]["Enums"]["status_state"] | null;
          strikes_count: number | null;
          team_points: number;
          website: string | null;
          weekly_maintenance_cost: number | null;
        };
        ComputedFields: never;
        Insert: {
          archived_at?: string | null;
          batch_id?: string | null;
          created_at?: string | null;
          current_week?: number | null;
          description?: string | null;
          formation_cost?: number | null;
          founder_id?: string | null;
          id?: string;
          logo_url?: string | null;
          member_count?: number | null;
          name: string;
          status?: Database["public"]["Enums"]["status_state"] | null;
          strikes_count?: number | null;
          team_points?: number;
          website?: string | null;
          weekly_maintenance_cost?: number | null;
        };
        Update: {
          archived_at?: string | null;
          batch_id?: string | null;
          created_at?: string | null;
          current_week?: number | null;
          description?: string | null;
          formation_cost?: number | null;
          founder_id?: string | null;
          id?: string;
          logo_url?: string | null;
          member_count?: number | null;
          name?: string;
          status?: Database["public"]["Enums"]["status_state"] | null;
          strikes_count?: number | null;
          team_points?: number;
          website?: string | null;
          weekly_maintenance_cost?: number | null;
        };
        Relationships: [
          {
            foreignKeyName: "teams_batch_id_fkey";
            columns: ["batch_id"];
            isOneToOne: false;
            referencedRelation: "diploma_batches";
            referencedColumns: ["id"];
          },
          {
            foreignKeyName: "teams_founder_id_fkey1";
            columns: ["founder_id"];
            isOneToOne: false;
            referencedRelation: "users";
            referencedColumns: ["id"];
          },
        ];
      };
      transactions: {
        Row: {
          achievement_id: string | null;
          activity_type: string;
          created_at: string | null;
          description: string | null;
          id: string;
          metadata: Json | null;
          points_change: number;
          points_type: string | null;
          revenue_stream_id: string | null;
          task_id: string | null;
          team_id: string | null;
          type: Database["public"]["Enums"]["transaction_type"];
          user_id: string;
          validated_by_user_id: string | null;
          week_number: number | null;
          week_year: number | null;
          xp_change: number;
        };
        ComputedFields: never;
        Insert: {
          achievement_id?: string | null;
          activity_type: string;
          created_at?: string | null;
          description?: string | null;
          id?: string;
          metadata?: Json | null;
          points_change?: number;
          points_type?: string | null;
          revenue_stream_id?: string | null;
          task_id?: string | null;
          team_id?: string | null;
          type: Database["public"]["Enums"]["transaction_type"];
          user_id: string;
          validated_by_user_id?: string | null;
          week_number?: number | null;
          week_year?: number | null;
          xp_change?: number;
        };
        Update: {
          achievement_id?: string | null;
          activity_type?: string;
          created_at?: string | null;
          description?: string | null;
          id?: string;
          metadata?: Json | null;
          points_change?: number;
          points_type?: string | null;
          revenue_stream_id?: string | null;
          task_id?: string | null;
          team_id?: string | null;
          type?: Database["public"]["Enums"]["transaction_type"];
          user_id?: string;
          validated_by_user_id?: string | null;
          week_number?: number | null;
          week_year?: number | null;
          xp_change?: number;
        };
        Relationships: [
          {
            foreignKeyName: "fk_tx_revenue_stream_id";
            columns: ["revenue_stream_id"];
            isOneToOne: false;
            referencedRelation: "revenue_streams";
            referencedColumns: ["id"];
          },
          {
            foreignKeyName: "fk_tx_task_id";
            columns: ["task_id"];
            isOneToOne: false;
            referencedRelation: "tasks";
            referencedColumns: ["id"];
          },
          {
            foreignKeyName: "transactions_achievement_id_fkey";
            columns: ["achievement_id"];
            isOneToOne: false;
            referencedRelation: "achievements";
            referencedColumns: ["id"];
          },
          {
            foreignKeyName: "transactions_team_id_fkey";
            columns: ["team_id"];
            isOneToOne: false;
            referencedRelation: "teams";
            referencedColumns: ["id"];
          },
          {
            foreignKeyName: "transactions_user_id_fkey";
            columns: ["user_id"];
            isOneToOne: false;
            referencedRelation: "users";
            referencedColumns: ["id"];
          },
          {
            foreignKeyName: "transactions_validated_by_user_id_fkey";
            columns: ["validated_by_user_id"];
            isOneToOne: false;
            referencedRelation: "users";
            referencedColumns: ["id"];
          },
        ];
      };
      user_achievements: {
        Row: {
          achievement_id: string;
          completed_at: string | null;
          created_at: string | null;
          id: string;
          points_awarded: number | null;
          user_id: string;
          xp_awarded: number | null;
        };
        ComputedFields: never;
        Insert: {
          achievement_id: string;
          completed_at?: string | null;
          created_at?: string | null;
          id?: string;
          points_awarded?: number | null;
          user_id: string;
          xp_awarded?: number | null;
        };
        Update: {
          achievement_id?: string;
          completed_at?: string | null;
          created_at?: string | null;
          id?: string;
          points_awarded?: number | null;
          user_id?: string;
          xp_awarded?: number | null;
        };
        Relationships: [
          {
            foreignKeyName: "user_achievements_achievement_id_fkey1";
            columns: ["achievement_id"];
            isOneToOne: false;
            referencedRelation: "achievements";
            referencedColumns: ["id"];
          },
          {
            foreignKeyName: "user_achievements_user_id_fkey1";
            columns: ["user_id"];
            isOneToOne: false;
            referencedRelation: "users";
            referencedColumns: ["id"];
          },
        ];
      };
      users: {
        Row: {
          avatar_url: string | null;
          batch_id: string | null;
          created_at: string | null;
          daily_validation_xp: number | null;
          email: string;
          graduation_level: number | null;
          id: string;
          invited_by: string | null;
          my_journey_credits: number;
          my_journey_xp: number;
          name: string | null;
          personal_code: string | null;
          primary_role: Database["public"]["Enums"]["primary_role_type"] | null;
          qwasar_username: string | null;
          startup_module_completed: boolean;
          status: Database["public"]["Enums"]["status_state"] | null;
          team_points: number;
          team_xp: number;
          total_points: number;
          total_xp: number;
          updated_at: string | null;
        };
        ComputedFields: never;
        Insert: {
          avatar_url?: string | null;
          batch_id?: string | null;
          created_at?: string | null;
          daily_validation_xp?: number | null;
          email: string;
          graduation_level?: number | null;
          id?: string;
          invited_by?: string | null;
          my_journey_credits?: number;
          my_journey_xp?: number;
          name?: string | null;
          personal_code?: string | null;
          primary_role?:
            Database["public"]["Enums"]["primary_role_type"] | null;
          qwasar_username?: string | null;
          startup_module_completed?: boolean;
          status?: Database["public"]["Enums"]["status_state"] | null;
          team_points?: number;
          team_xp?: number;
          total_points?: number;
          total_xp?: number;
          updated_at?: string | null;
        };
        Update: {
          avatar_url?: string | null;
          batch_id?: string | null;
          created_at?: string | null;
          daily_validation_xp?: number | null;
          email?: string;
          graduation_level?: number | null;
          id?: string;
          invited_by?: string | null;
          my_journey_credits?: number;
          my_journey_xp?: number;
          name?: string | null;
          personal_code?: string | null;
          primary_role?:
            Database["public"]["Enums"]["primary_role_type"] | null;
          qwasar_username?: string | null;
          startup_module_completed?: boolean;
          status?: Database["public"]["Enums"]["status_state"] | null;
          team_points?: number;
          team_xp?: number;
          total_points?: number;
          total_xp?: number;
          updated_at?: string | null;
        };
        Relationships: [
          {
            foreignKeyName: "users_batch_id_fkey";
            columns: ["batch_id"];
            isOneToOne: false;
            referencedRelation: "diploma_batches";
            referencedColumns: ["id"];
          },
        ];
      };
      weekly_report_email_log: {
        Row: {
          context: string;
          email: string;
          id: string;
          kind: string;
          sent_at: string;
          user_id: string;
          week_number: number;
          week_year: number;
        };
        ComputedFields: never;
        Insert: {
          context: string;
          email: string;
          id?: string;
          kind: string;
          sent_at?: string;
          user_id: string;
          week_number: number;
          week_year: number;
        };
        Update: {
          context?: string;
          email?: string;
          id?: string;
          kind?: string;
          sent_at?: string;
          user_id?: string;
          week_number?: number;
          week_year?: number;
        };
        Relationships: [
          {
            foreignKeyName: "weekly_report_email_log_user_id_fkey";
            columns: ["user_id"];
            isOneToOne: false;
            referencedRelation: "users";
            referencedColumns: ["id"];
          },
        ];
      };
      weekly_reports: {
        Row: {
          context: string | null;
          created_at: string | null;
          id: string;
          status: string | null;
          submission_data: Json | null;
          submitted_at: string | null;
          team_id: string | null;
          updated_at: string | null;
          user_id: string;
          week_end_date: string;
          week_number: number;
          week_start_date: string;
          week_year: number;
        };
        ComputedFields: never;
        Insert: {
          context?: string | null;
          created_at?: string | null;
          id?: string;
          status?: string | null;
          submission_data?: Json | null;
          submitted_at?: string | null;
          team_id?: string | null;
          updated_at?: string | null;
          user_id: string;
          week_end_date: string;
          week_number: number;
          week_start_date: string;
          week_year: number;
        };
        Update: {
          context?: string | null;
          created_at?: string | null;
          id?: string;
          status?: string | null;
          submission_data?: Json | null;
          submitted_at?: string | null;
          team_id?: string | null;
          updated_at?: string | null;
          user_id?: string;
          week_end_date?: string;
          week_number?: number;
          week_start_date?: string;
          week_year?: number;
        };
        Relationships: [
          {
            foreignKeyName: "weekly_reports_team_id_fkey1";
            columns: ["team_id"];
            isOneToOne: false;
            referencedRelation: "teams";
            referencedColumns: ["id"];
          },
          {
            foreignKeyName: "weekly_reports_user_id_fkey1";
            columns: ["user_id"];
            isOneToOne: false;
            referencedRelation: "users";
            referencedColumns: ["id"];
          },
        ];
      };
    };
    Views: {
      [_ in never]: never;
    };
    Functions: {
      _admin_scope_teams: { Args: { p_batch_id: string }; Returns: string[] };
      _admin_scope_users: { Args: { p_batch_id: string }; Returns: string[] };
      _analytics_assert_admin: {
        Args: Record<PropertyKey, never>;
        Returns: undefined;
      };
      _analytics_events_v1: {
        Args: { p_batch_id: string; p_include_test?: boolean };
        Returns: {
          at: string;
          user_id: string;
        }[];
      };
      _analytics_last_active_v1: {
        Args: { p_batch_id: string; p_include_test?: boolean };
        Returns: {
          last_active: string;
          user_id: string;
        }[];
      };
      _analytics_outcomes_batch_v1: {
        Args: { p_batch_id: string };
        Returns: Json;
      };
      _analytics_phase_v1: {
        Args: { p_batch_id: string; p_include_test?: boolean };
        Returns: {
          completed: number;
          highest_phase: number;
          phases_total: number;
          total: number;
          user_id: string;
        }[];
      };
      _analytics_scope_students_v1: {
        Args: { p_batch_id: string; p_include_test?: boolean };
        Returns: {
          batch_id: string;
          created_at: string;
          name: string;
          user_id: string;
        }[];
      };
      _analytics_settings_v1: {
        Args: Record<PropertyKey, never>;
        Returns: Json;
      };
      _analytics_week_v1: {
        Args: { p_batch_id: string; p_date: string };
        Returns: number;
      };
      _find_teammates_open_v1: {
        Args: { p_user_id: string };
        Returns: boolean;
      };
      _qwasar_norm_name_v1: { Args: { p: string }; Returns: string };
      _teammate_candidate_ids_v1: {
        Args: { p_user_id: string };
        Returns: string[];
      };
      _teammate_card_v1: { Args: { p_user_id: string }; Returns: Json };
      _teammate_person_v1: { Args: { p_user_id: string }; Returns: Json };
      _teammate_pool_signature_v1: {
        Args: { p_user_id: string };
        Returns: string;
      };
      _teammate_run_stale_v1: { Args: { p_user_id: string }; Returns: boolean };
      accept_external_task_for_review: {
        Args: { p_progress_id: string };
        Returns: Json;
      };
      accept_external_task_for_review_backup_v1: {
        Args: { p_progress_id: string };
        Returns: Json;
      };
      add_peer_review_history_entry: {
        Args: {
          p_decision?: string;
          p_event_type: string;
          p_feedback?: string;
          p_progress_id: string;
          p_reviewer_id?: string;
        };
        Returns: boolean;
      };
      admin_change_team_founder_v1: {
        Args: { p_new_founder_id: string; p_team_id: string };
        Returns: Json;
      };
      ai_review_apply_decision_v1: {
        Args: { p_outcome: string; p_payload?: Json; p_review_id: string };
        Returns: Json;
      };
      ai_review_apply_decision_v1_backup_v2: {
        Args: { p_outcome: string; p_payload?: Json; p_review_id: string };
        Returns: Json;
      };
      ai_review_claim_v1: {
        Args: { p_review_id: string };
        Returns: {
          attempt: number;
          claimed_at: string | null;
          confidence: number | null;
          cost_usd: number | null;
          created_at: string;
          criteria_results: Json | null;
          criteria_snapshot: NonNullable<Json>;
          decided_by: string | null;
          decision: boolean | null;
          error: string | null;
          evidence_manifest: Json | null;
          feedback: string | null;
          finished_at: string | null;
          id: string;
          input_tokens: number | null;
          model: string | null;
          output_tokens: number | null;
          progress_id: string;
          prompt_version: string | null;
          raw_response: Json | null;
          reject_reason: string | null;
          retry_count: number;
          stage: string | null;
          started_at: string | null;
          status: string;
          submission_snapshot: NonNullable<Json>;
          task_id: string;
          updated_at: string;
          user_id: string;
        }[];
        SetofOptions: {
          from: "*";
          to: "ai_task_reviews";
          isOneToOne: false;
          isSetofReturn: true;
        };
      };
      ai_review_kick_worker_v1: {
        Args: { p_review_id: string };
        Returns: undefined;
      };
      ai_review_normalize_submission_v1: {
        Args: { p_raw: Json };
        Returns: Json;
      };
      ai_review_requeue_stale_v1: {
        Args: Record<PropertyKey, never>;
        Returns: number;
      };
      analytics_dismiss_v1: {
        Args: { p_note: string; p_user_id: string };
        Returns: string;
      };
      api_weekly_motivation: {
        Args: { p_from: string; p_to: string };
        Returns: Json;
      };
      assert_admin_or_service_v1: {
        Args: Record<PropertyKey, never>;
        Returns: undefined;
      };
      assign_individual_task: {
        Args: { p_task_id: string; p_user_id: string };
        Returns: Json;
      };
      assign_tasks_to_new_team: {
        Args: { team_id_param: string };
        Returns: undefined;
      };
      assign_team_task_to_progress: {
        Args: {
          p_assigned_by_user_id?: string;
          p_assigned_to_user_id?: string;
          p_task_id: string;
          p_team_id: string;
        };
        Returns: Json;
      };
      assign_user_to_task_simple: {
        Args: {
          p_assigned_by_user_id?: string;
          p_progress_id: string;
          p_user_id: string;
        };
        Returns: {
          message: string;
          success: boolean;
        }[];
      };
      assign_user_to_task_simple_backup_v1: {
        Args: {
          p_assigned_by_user_id?: string;
          p_progress_id: string;
          p_user_id: string;
        };
        Returns: {
          message: string;
          success: boolean;
        }[];
      };
      assign_user_to_template_task: {
        Args: {
          p_assigned_by_user_id?: string;
          p_task_id: string;
          p_user_id: string;
        };
        Returns: Json;
      };
      assistant_flag_message_v1: {
        Args: { p_message_id: string };
        Returns: undefined;
      };
      assistant_send_message_v1: {
        Args: { p_content: string; p_page_context: Json; p_thread_id: string };
        Returns: Json;
      };
      award_team_achievement: {
        Args: { p_achievement_id: string; p_team_id: string };
        Returns: Json;
      };
      award_team_achievement_backup_v1: {
        Args: { p_achievement_id: string; p_team_id: string };
        Returns: Json;
      };
      award_team_achievement_backup_v2: {
        Args: { p_achievement_id: string; p_team_id: string };
        Returns: Json;
      };
      calculate_user_week_metrics: {
        Args: { p_user_id: string; p_week_number: number; p_week_year: number };
        Returns: Json;
      };
      cancel_client_meeting: {
        Args: { p_meeting_id: string };
        Returns: undefined;
      };
      cancel_meeting: { Args: { p_meeting_id: string }; Returns: Json };
      cancel_team_invitation_v1: {
        Args: { p_invitation_id: string };
        Returns: Json;
      };
      check_and_award_achievement: {
        Args: { p_achievement_id: string; p_user_id: string };
        Returns: Json;
      };
      check_and_award_achievement_backup_v1: {
        Args: { p_achievement_id: string; p_user_id: string };
        Returns: Json;
      };
      check_and_award_achievement_v2: {
        Args: { p_achievement_id: string; p_user_id: string };
        Returns: Json;
      };
      check_missed_weekly_reports: {
        Args: Record<PropertyKey, never>;
        Returns: {
          missed_weeks: number;
          team_id: string;
        }[];
      };
      check_missed_weekly_reports_team_context: {
        Args: Record<PropertyKey, never>;
        Returns: {
          team_id: string;
          team_name: string;
          user_id: string;
          user_name: string;
          week_end: string;
          week_number: number;
          week_start: string;
          week_year: number;
        }[];
      };
      check_missed_weekly_reports_team_context_backup_v1: {
        Args: Record<PropertyKey, never>;
        Returns: {
          team_id: string;
          team_name: string;
          user_id: string;
          user_name: string;
          week_end: string;
          week_number: number;
          week_start: string;
          week_year: number;
        }[];
      };
      check_missed_weekly_reports_team_context_backup_v2: {
        Args: Record<PropertyKey, never>;
        Returns: {
          team_id: string;
          team_name: string;
          user_id: string;
          user_name: string;
          week_end: string;
          week_number: number;
          week_start: string;
          week_year: number;
        }[];
      };
      check_missed_weekly_reports_team_context_backup_v3: {
        Args: Record<PropertyKey, never>;
        Returns: {
          team_id: string;
          team_name: string;
          user_id: string;
          user_name: string;
          week_end: string;
          week_number: number;
          week_start: string;
          week_year: number;
        }[];
      };
      check_simple_rate_limit: {
        Args: { p_action_type: string; p_limit?: number; p_user_id: string };
        Returns: boolean;
      };
      claim_diploma_number: { Args: { p_batch_id: string }; Returns: string };
      cleanup_test_scholarship_agreements: {
        Args: Record<PropertyKey, never>;
        Returns: number;
      };
      close_batch_v1: {
        Args: {
          p_batch_id: string;
          p_team_ids: string[];
          p_user_ids: string[];
        };
        Returns: Json;
      };
      complete_individual_task: {
        Args: {
          p_progress_id: string;
          p_submission_data?: Json;
          p_submission_notes?: string;
        };
        Returns: Json;
      };
      complete_meeting: { Args: { p_meeting_id: string }; Returns: Json };
      complete_meeting_backup_v1: {
        Args: { p_meeting_id: string };
        Returns: Json;
      };
      create_individual_task_and_assign_to_users: {
        Args: {
          p_achievement_id?: string;
          p_auto_assign_to_new_teams?: boolean;
          p_base_points_reward?: number;
          p_base_xp_reward?: number;
          p_category?: Database["public"]["Enums"]["task_category_type"];
          p_deliverables?: string[];
          p_description?: string;
          p_detailed_instructions?: string;
          p_difficulty_level?: number;
          p_estimated_hours?: number;
          p_learning_objectives?: string[];
          p_minimum_team_level?: number;
          p_peer_review_criteria?: Json;
          p_prerequisite_template_codes?: string[];
          p_priority?: Database["public"]["Enums"]["task_priority_type"];
          p_requires_review?: boolean;
          p_resources?: Json;
          p_review_instructions?: string;
          p_sort_order?: number;
          p_tags?: string[];
          p_template_code: string;
          p_tips_content?: Json;
          p_title: string;
        };
        Returns: Json;
      };
      create_notification: {
        Args: {
          p_data?: Json;
          p_message?: string;
          p_title: string;
          p_type: string;
          p_user_id: string;
        };
        Returns: string;
      };
      create_progress_if_needed_v2: {
        Args: {
          p_context?: string;
          p_task_id: string;
          p_team_id?: string;
          p_user_id?: string;
        };
        Returns: string;
      };
      create_team_atomic: {
        Args: {
          p_description: string;
          p_founder_id: string;
          p_team_name: string;
        };
        Returns: Json;
      };
      create_team_atomic_backup_v1: {
        Args: {
          p_description: string;
          p_founder_id: string;
          p_team_name: string;
        };
        Returns: Json;
      };
      decrement_team_strikes_count: {
        Args: { team_id_param: string };
        Returns: undefined;
      };
      delete_task_submission_draft_v1: {
        Args: { p_progress_id: string };
        Returns: number;
      };
      deprecated_decrement_team_member_count: {
        Args: { team_id: string };
        Returns: undefined;
      };
      disband_all_team_members: {
        Args: { team_id_param: string };
        Returns: undefined;
      };
      distribute_team_rewards: {
        Args: {
          p_points_amount: number;
          p_progress_id?: string;
          p_reviewer_id?: string;
          p_task_id?: string;
          p_task_title?: string;
          p_team_id: string;
          p_xp_amount: number;
        };
        Returns: Json;
      };
      distribute_team_rewards_v2: {
        Args: {
          p_points_amount: number;
          p_progress_id?: string;
          p_reviewer_id?: string;
          p_task_id?: string;
          p_task_title?: string;
          p_team_id: string;
          p_xp_amount: number;
        };
        Returns: Json;
      };
      explain_strike_v1: {
        Args: { p_explanation: string; p_strike_id: string };
        Returns: Json;
      };
      generate_weekly_leaderboard_snapshots: {
        Args: { p_week_number?: number; p_week_year?: number };
        Returns: Json;
      };
      generate_weekly_leaderboard_snapshots_v2: {
        Args: { p_week_number?: number; p_week_year?: number };
        Returns: Json;
      };
      generate_weekly_team_leaderboard_snapshots: {
        Args: { p_week_number?: number; p_week_year?: number };
        Returns: Json;
      };
      generate_weekly_team_leaderboard_snapshots_backup_v1: {
        Args: { p_week_number?: number; p_week_year?: number };
        Returns: Json;
      };
      get_admin_activity_v1: {
        Args: {
          p_from?: string;
          p_kinds?: string[];
          p_limit?: number;
          p_offset?: number;
          p_to?: string;
          p_user_id?: string;
        };
        Returns: {
          actor_name: string;
          actor_user_id: string;
          amount_points: number;
          amount_xp: number;
          detail: string;
          extra: Json;
          id: string;
          kind: string;
          object_title: string;
          occurred_at: string;
          ref_id: string;
          status: string;
          subject_name: string;
          subject_user_id: string;
          team_name: string;
        }[];
      };
      get_admin_program_health: {
        Args: Record<PropertyKey, never>;
        Returns: {
          active_14d: number;
          active_7d: number;
          at_risk_students: number;
          avg_xp_per_student: number;
          pending_reviews: number;
          pending_strikes: number;
          reports_last_week: number;
          reports_this_week: number;
          tasks_last_week: number;
          tasks_this_week: number;
          total_active_teams: number;
          total_students: number;
        }[];
      };
      get_admin_program_health_v2: {
        Args: Record<PropertyKey, never>;
        Returns: {
          active_14d: number;
          active_7d: number;
          at_risk_students: number;
          avg_xp_per_student: number;
          pending_reviews: number;
          pending_strikes: number;
          reports_last_week: number;
          reports_this_week: number;
          students_active: number;
          students_active_wow_delta: number;
          students_at_risk: number;
          students_at_risk_wow_delta: number;
          students_slowing: number;
          tasks_last_week: number;
          tasks_this_week: number;
          teams_active: number;
          teams_active_wow_delta: number;
          teams_at_risk: number;
          teams_at_risk_wow_delta: number;
          teams_slowing: number;
          total_active_teams: number;
          total_students: number;
        }[];
      };
      get_admin_program_health_v3: {
        Args: Record<PropertyKey, never>;
        Returns: {
          active_14d: number;
          active_7d: number;
          at_risk_students: number;
          avg_xp_per_student: number;
          pending_reviews: number;
          pending_strikes: number;
          reports_last_week: number;
          reports_this_week: number;
          students_active: number;
          students_active_wow_delta: number;
          students_at_risk: number;
          students_at_risk_wow_delta: number;
          students_slowing: number;
          tasks_last_week: number;
          tasks_this_week: number;
          teams_active: number;
          teams_active_wow_delta: number;
          teams_at_risk: number;
          teams_at_risk_wow_delta: number;
          teams_slowing: number;
          total_active_teams: number;
          total_students: number;
        }[];
      };
      get_admin_program_health_v4: {
        Args: { p_batch_id?: string };
        Returns: {
          active_14d: number;
          active_7d: number;
          at_risk_students: number;
          avg_xp_per_student: number;
          pending_reviews: number;
          pending_strikes: number;
          reports_last_week: number;
          reports_this_week: number;
          students_active: number;
          students_active_wow_delta: number;
          students_at_risk: number;
          students_at_risk_wow_delta: number;
          students_slowing: number;
          tasks_last_week: number;
          tasks_this_week: number;
          teams_active: number;
          teams_active_wow_delta: number;
          teams_at_risk: number;
          teams_at_risk_wow_delta: number;
          teams_slowing: number;
          total_active_teams: number;
          total_students: number;
        }[];
      };
      get_admin_task_pipeline_v1: {
        Args: Record<PropertyKey, never>;
        Returns: {
          activity_type: string;
          count: number;
          status: string;
        }[];
      };
      get_admin_task_pipeline_v2: {
        Args: { p_batch_id?: string };
        Returns: {
          activity_type: string;
          count: number;
          status: string;
        }[];
      };
      get_admin_weekly_trends: {
        Args: Record<PropertyKey, never>;
        Returns: {
          active_students: number;
          report_submissions: number;
          tasks_completed: number;
          week_label: string;
          week_number: number;
          week_year: number;
        }[];
      };
      get_admin_weekly_trends_v2: {
        Args: { p_batch_id: string };
        Returns: {
          active_students: number;
          report_submissions: number;
          tasks_completed: number;
          week_label: string;
          week_number: number;
          week_year: number;
        }[];
      };
      get_ai_review_admin_summary_v1: {
        Args: Record<PropertyKey, never>;
        Returns: Json;
      };
      get_ai_review_status_v1: {
        Args: { p_progress_id: string };
        Returns: Json;
      };
      get_analytics_attention_v1: {
        Args: { p_batch_id: string; p_include_test?: boolean };
        Returns: {
          dismissed_until: string;
          last_active: string;
          name: string;
          reasons: string[];
          severity: number;
          team_name: string;
          user_id: string;
        }[];
      };
      get_analytics_economy: {
        Args: Record<PropertyKey, never>;
        Returns: Json;
      };
      get_analytics_economy_v2: { Args: { p_batch_id: string }; Returns: Json };
      get_analytics_meetings: {
        Args: Record<PropertyKey, never>;
        Returns: Json;
      };
      get_analytics_meetings_v2: {
        Args: { p_batch_id: string };
        Returns: Json;
      };
      get_analytics_milestones_v1: {
        Args: { p_batch_id: string };
        Returns: Json;
      };
      get_analytics_my_journey_v1: {
        Args: { p_batch_id: string; p_include_test?: boolean };
        Returns: Json;
      };
      get_analytics_outcomes_v1: {
        Args: { p_batch_a: string; p_batch_b?: string };
        Returns: Json;
      };
      get_analytics_overview: {
        Args: Record<PropertyKey, never>;
        Returns: {
          active_teams: number;
          avg_score: number;
          commitments_completed: number;
          commitments_total: number;
          expected_reporters: number;
          high_scores: number;
          low_scores: number;
          max_score: number;
          min_score: number;
          real_blockers: number;
          reports: number;
          week_start: string;
        }[];
      };
      get_analytics_overview_v2: {
        Args: { p_batch_id: string };
        Returns: {
          active_teams: number;
          avg_score: number;
          commitments_completed: number;
          commitments_total: number;
          expected_reporters: number;
          high_scores: number;
          low_scores: number;
          max_score: number;
          min_score: number;
          real_blockers: number;
          reports: number;
          week_start: string;
        }[];
      };
      get_analytics_overview_v3: {
        Args: { p_batch_id: string };
        Returns: {
          active_teams: number;
          avg_score: number;
          commitments_completed: number;
          commitments_total: number;
          expected_reporters: number;
          high_scores: number;
          low_scores: number;
          max_score: number;
          min_score: number;
          real_blockers: number;
          reports: number;
          week_start: string;
        }[];
      };
      get_analytics_pulse_v1: { Args: { p_batch_id: string }; Returns: Json };
      get_analytics_retention: {
        Args: Record<PropertyKey, never>;
        Returns: Json;
      };
      get_analytics_retention_v2: {
        Args: { p_batch_id: string };
        Returns: Json;
      };
      get_analytics_review_quality_v1: {
        Args: { p_batch_id: string; p_include_test?: boolean };
        Returns: {
          approved: number;
          first_pass_rate: number;
          journey: string;
          mean_attempts: number;
          median_hours: number;
          phase: string;
          rejections: number;
          sample_feedback: string[];
          stale_in_progress: number;
          started: number;
          task_id: string;
          title: string;
        }[];
      };
      get_analytics_strikes: {
        Args: Record<PropertyKey, never>;
        Returns: Json;
      };
      get_analytics_strikes_v2: { Args: { p_batch_id: string }; Returns: Json };
      get_analytics_student_detail: {
        Args: { p_user_id: string };
        Returns: {
          alignment_reason: string;
          biggest_achievement: string;
          blockers: string;
          commitments_completed: number;
          commitments_total: number;
          help_needed: string;
          key_insight: string;
          report_id: string;
          score: number;
          submitted_at: string;
          week_start: string;
        }[];
      };
      get_analytics_students: {
        Args: Record<PropertyKey, never>;
        Returns: {
          avg_score: number;
          last_submitted: string;
          latest_score: number;
          latest_week: string;
          prior_avg: number;
          recent_avg: number;
          scores: Json;
          team_name: string;
          user_id: string;
          user_name: string;
          weeks_submitted: number;
        }[];
      };
      get_analytics_students_v2: {
        Args: { p_batch_id: string };
        Returns: {
          avg_score: number;
          last_submitted: string;
          latest_score: number;
          latest_week: string;
          prior_avg: number;
          recent_avg: number;
          scores: Json;
          team_name: string;
          user_id: string;
          user_name: string;
          weeks_submitted: number;
        }[];
      };
      get_analytics_task_friction: {
        Args: Record<PropertyKey, never>;
        Returns: Json;
      };
      get_analytics_task_friction_v2: {
        Args: { p_batch_id: string };
        Returns: Json;
      };
      get_analytics_tasks: { Args: Record<PropertyKey, never>; Returns: Json };
      get_analytics_tasks_v2: { Args: { p_batch_id: string }; Returns: Json };
      get_analytics_team_detail: {
        Args: { p_team_id: string };
        Returns: {
          alignment_reason: string;
          blockers: string;
          key_insight: string;
          report_id: string;
          score: number;
          submitted_at: string;
          team_recognition: string;
          user_id: string;
          user_name: string;
          week_start: string;
        }[];
      };
      get_analytics_teams: {
        Args: Record<PropertyKey, never>;
        Returns: {
          avg_score: number;
          reports: number;
          team_id: string;
          team_name: string;
          team_status: string;
          week_start: string;
        }[];
      };
      get_analytics_teams_v2: {
        Args: { p_batch_id: string };
        Returns: {
          avg_score: number;
          reports: number;
          team_id: string;
          team_name: string;
          team_status: string;
          week_start: string;
        }[];
      };
      get_analytics_week_detail: {
        Args: { p_week_start: string };
        Returns: {
          alignment_reason: string;
          blockers: string;
          report_id: string;
          score: number;
          submitted_at: string;
          team_id: string;
          team_name: string;
          user_id: string;
          user_name: string;
        }[];
      };
      get_analytics_week_detail_v2: {
        Args: { p_batch_id: string; p_week_start: string };
        Returns: {
          alignment_reason: string;
          blockers: string;
          report_id: string;
          score: number;
          submitted_at: string;
          team_id: string;
          team_name: string;
          user_id: string;
          user_name: string;
        }[];
      };
      get_assistant_admin_stats_v1: {
        Args: Record<PropertyKey, never>;
        Returns: Json;
      };
      get_assistant_admin_threads_v1: {
        Args: {
          p_flagged_only?: boolean;
          p_limit?: number;
          p_offset?: number;
          p_user_id?: string;
        };
        Returns: {
          cost_usd: number;
          created_at: string;
          flagged_count: number;
          id: string;
          message_count: number;
          student_avatar: string;
          student_name: string;
          title: string;
          updated_at: string;
          user_id: string;
        }[];
      };
      get_audit_logs: {
        Args: {
          p_action?: string;
          p_from_date?: string;
          p_limit?: number;
          p_offset?: number;
          p_table_name?: string;
          p_to_date?: string;
          p_user_id?: string;
        };
        Returns: {
          action: string;
          changed_by_email: string;
          changed_by_name: string;
          changed_by_user_id: string;
          changed_fields: string[];
          created_at: string;
          id: string;
          new_data: Json;
          old_data: Json;
          record_id: string;
          table_name: string;
        }[];
      };
      get_audit_logs_v2: {
        Args: {
          p_action?: string;
          p_category?: string;
          p_from_date?: string;
          p_limit?: number;
          p_offset?: number;
          p_table_name?: string;
          p_to_date?: string;
          p_user_id?: string;
        };
        Returns: {
          action: string;
          affected_team_name: string;
          affected_user_name: string;
          category: string;
          changed_by_email: string;
          changed_by_name: string;
          changed_by_user_id: string;
          changed_fields: string[];
          created_at: string;
          id: string;
          new_data: Json;
          old_data: Json;
          record_id: string;
          table_name: string;
        }[];
      };
      get_available_templates_for_team: {
        Args: { p_team_id: string };
        Returns: {
          category: Database["public"]["Enums"]["task_category_type"];
          credits_reward: number;
          description: string;
          difficulty_level: number;
          estimated_hours: number;
          is_assigned: boolean;
          prerequisites_met: boolean;
          priority: Database["public"]["Enums"]["task_priority_type"];
          sort_order: number;
          task_status: Database["public"]["Enums"]["task_status_type"];
          template_code: string;
          template_id: string;
          title: string;
          xp_reward: number;
        }[];
      };
      get_available_users_for_invitation: {
        Args: { p_search_term?: string; p_team_id: string };
        Returns: {
          avatar_url: string;
          email: string;
          graduation_level: number;
          id: string;
          name: string;
        }[];
      };
      get_available_users_for_invitation_backup_v1: {
        Args: { p_search_term?: string; p_team_id: string };
        Returns: {
          avatar_url: string;
          email: string;
          graduation_level: number;
          id: string;
          name: string;
        }[];
      };
      get_batch_close_preview_v1: {
        Args: { p_batch_id: string };
        Returns: Json;
      };
      get_dashboard_action_items: {
        Args: { p_user_id: string };
        Returns: {
          leaderboard_rank: number;
          leaderboard_total_users: number;
          leaderboard_xp_change: number;
          pending_reviews_count: number;
          pending_tasks_count: number;
          total_points: number;
          total_xp: number;
          weekly_report_submitted: boolean;
        }[];
      };
      get_dashboard_action_items_backup_v1: {
        Args: { p_user_id: string };
        Returns: {
          leaderboard_rank: number;
          leaderboard_total_users: number;
          leaderboard_xp_change: number;
          pending_reviews_count: number;
          pending_tasks_count: number;
          total_points: number;
          total_xp: number;
          weekly_report_submitted: boolean;
        }[];
      };
      get_dashboard_action_items_backup_v2: {
        Args: { p_user_id: string };
        Returns: {
          leaderboard_rank: number;
          leaderboard_total_users: number;
          leaderboard_xp_change: number;
          pending_reviews_count: number;
          pending_tasks_count: number;
          total_points: number;
          total_xp: number;
          weekly_report_submitted: boolean;
        }[];
      };
      get_dashboard_overview: {
        Args: { p_user_id: string };
        Returns: {
          completed_achievements: number;
          completed_tasks: number;
          teams_data: Json;
          total_achievements: number;
          total_points: number;
          total_tasks: number;
          total_xp: number;
        }[];
      };
      get_dashboard_overview_v2: {
        Args: { p_user_id: string };
        Returns: {
          completed_achievements: number;
          completed_tasks: number;
          my_journey_credits: number;
          my_journey_xp: number;
          team_points: number;
          team_xp: number;
          teams_data: Json;
          total_achievements: number;
          total_points: number;
          total_tasks: number;
          total_xp: number;
        }[];
      };
      get_dashboard_overview_v2_backup_v1: {
        Args: { p_user_id: string };
        Returns: {
          completed_achievements: number;
          completed_tasks: number;
          my_journey_credits: number;
          my_journey_xp: number;
          team_points: number;
          team_xp: number;
          teams_data: Json;
          total_achievements: number;
          total_points: number;
          total_tasks: number;
          total_xp: number;
        }[];
      };
      get_diploma_data: { Args: { p_user_id: string }; Returns: Json };
      get_diploma_data_v2: { Args: { p_user_id: string }; Returns: Json };
      get_enhanced_team_tasks: {
        Args: { p_team_id: string };
        Returns: {
          assigned_at: string;
          assigned_to_user_id: string;
          assignee_avatar_url: string;
          assignee_name: string;
          category: string;
          completed_at: string;
          created_at: string;
          credits_reward: number;
          description: string;
          difficulty_level: number;
          estimated_hours: number;
          is_available: boolean;
          prerequisites_met: boolean;
          priority: Database["public"]["Enums"]["task_priority_type"];
          requires_review: boolean;
          review_instructions: string;
          sort_order: number;
          started_at: string;
          status: Database["public"]["Enums"]["task_status_type"];
          task_id: string;
          template_code: string;
          template_id: string;
          title: string;
          updated_at: string;
          xp_reward: number;
        }[];
      };
      get_find_teammates_v1: {
        Args: Record<PropertyKey, never>;
        Returns: Json;
      };
      get_individual_weekly_report_status_v1: {
        Args: Record<PropertyKey, never>;
        Returns: Json;
      };
      get_individual_weekly_report_status_v1_backup_v1: {
        Args: Record<PropertyKey, never>;
        Returns: Json;
      };
      get_invitation_status: {
        Args: Record<PropertyKey, never>;
        Returns: {
          accepted_at: string;
          email: string;
          first_name: string;
          invited_at: string;
          invited_by: string;
          is_expired: boolean;
          last_name: string;
          status: string;
          user_id: string;
        }[];
      };
      get_leaderboard_data: {
        Args: {
          p_limit?: number;
          p_week_number?: number;
          p_week_year?: number;
        };
        Returns: {
          achievements_change: number;
          achievements_count: number;
          points_change: number;
          rank_change: number;
          rank_position: number;
          tasks_change: number;
          tasks_completed: number;
          team_name: string;
          total_points: number;
          total_xp: number;
          user_avatar_url: string;
          user_email: string;
          user_id: string;
          user_name: string;
          xp_change: number;
        }[];
      };
      get_live_leaderboard_data: {
        Args: { p_limit?: number };
        Returns: {
          achievements_change: number;
          achievements_count: number;
          is_new_entry: boolean;
          peer_reviews_count: number;
          points_change: number;
          rank_change: number;
          rank_position: number;
          tasks_change: number;
          tasks_completed: number;
          team_name: string;
          total_points: number;
          total_xp: number;
          user_avatar_url: string;
          user_email: string;
          user_id: string;
          user_name: string;
          weekly_reports_count: number;
          xp_change: number;
        }[];
      };
      get_live_my_journey_leaderboard_v1: {
        Args: { p_limit?: number };
        Returns: {
          my_journey_credits: number;
          my_journey_xp: number;
          rank_position: number;
          tasks_completed: number;
          user_avatar_url: string;
          user_id: string;
          user_name: string;
        }[];
      };
      get_live_my_journey_leaderboard_v2: {
        Args: { p_limit?: number };
        Returns: {
          background_lean: string;
          my_journey_credits: number;
          my_journey_xp: number;
          rank_position: number;
          tasks_completed: number;
          user_avatar_url: string;
          user_id: string;
          user_name: string;
        }[];
      };
      get_live_team_leaderboard_data: {
        Args: { p_limit?: number };
        Returns: {
          is_new_entry: boolean;
          meetings_change: number;
          meetings_count: number;
          member_count: number;
          points_change: number;
          rank_change: number;
          rank_position: number;
          tasks_change: number;
          tasks_completed: number;
          team_id: string;
          team_logo_url: string;
          team_name: string;
          total_points: number;
          total_xp: number;
          xp_change: number;
          xp_per_member: number;
        }[];
      };
      get_live_team_leaderboard_data_backup_v1: {
        Args: { p_limit?: number };
        Returns: {
          is_new_entry: boolean;
          meetings_change: number;
          meetings_count: number;
          member_count: number;
          points_change: number;
          rank_change: number;
          rank_position: number;
          tasks_change: number;
          tasks_completed: number;
          team_id: string;
          team_logo_url: string;
          team_name: string;
          total_points: number;
          total_xp: number;
          xp_change: number;
          xp_per_member: number;
        }[];
      };
      get_live_team_members_leaderboard_v1: {
        Args: { p_limit?: number };
        Returns: {
          achievements_change: number;
          achievements_count: number;
          is_new_entry: boolean;
          peer_reviews_count: number;
          points_change: number;
          rank_change: number;
          rank_position: number;
          tasks_change: number;
          tasks_completed: number;
          team_name: string;
          total_points: number;
          total_xp: number;
          user_avatar_url: string;
          user_email: string;
          user_id: string;
          user_name: string;
          weekly_reports_count: number;
          xp_change: number;
        }[];
      };
      get_live_weekly_leaderboard_data: {
        Args: { p_limit?: number };
        Returns: {
          achievements_change: number;
          achievements_count: number;
          peer_reviews_count: number;
          points_change: number;
          rank_change: number;
          rank_position: number;
          tasks_change: number;
          tasks_completed: number;
          team_name: string;
          total_points: number;
          total_xp: number;
          user_avatar_url: string;
          user_email: string;
          user_id: string;
          user_name: string;
          weekly_reports_count: number;
          xp_change: number;
        }[];
      };
      get_my_journey_overview_v1: {
        Args: { p_user_id: string };
        Returns: Json;
      };
      get_my_journey_overview_v1_backup_v1: {
        Args: { p_user_id: string };
        Returns: Json;
      };
      get_my_journey_recurring_status_v1: {
        Args: Record<PropertyKey, never>;
        Returns: {
          achievement_id: string;
          achievement_name: string;
          cooldown_days: number;
          has_active_instance: boolean;
          is_recurring: boolean;
          last_completion: string;
          latest_progress_id: string;
          next_available: string;
          progress_status: Database["public"]["Enums"]["task_status_type"];
          recurring_status: string;
          task_id: string;
          template_code: string;
          title: string;
        }[];
      };
      get_program_assistant_latest_v1: {
        Args: Record<PropertyKey, never>;
        Returns: Json;
      };
      get_recurring_task_status: {
        Args: { team_id_param: string; user_id_param?: string };
        Returns: {
          achievement_id: string;
          achievement_name: string;
          cooldown_days: number;
          has_active_instance: boolean;
          is_recurring: boolean;
          last_completion: string;
          latest_progress_id: string;
          next_available: string;
          recurring_status: string;
          task_id: string;
          template_code: string;
          title: string;
        }[];
      };
      get_recurring_task_status_backup: {
        Args: { p_task_id: string; p_team_id: string };
        Returns: {
          cooldown_hours: number;
          is_available: boolean;
          last_completed_at: string;
          next_available_at: string;
          task_id: string;
        }[];
      };
      get_rewards_activity: {
        Args: {
          p_from_date?: string;
          p_limit?: number;
          p_offset?: number;
          p_to_date?: string;
          p_user_id?: string;
        };
        Returns: {
          activity_type: string;
          created_at: string;
          description: string;
          id: string;
          points_change: number;
          task_name: string;
          team_name: string;
          type: string;
          user_email: string;
          user_id: string;
          user_name: string;
          xp_change: number;
        }[];
      };
      get_riga_week_boundaries: {
        Args: { input_date?: string };
        Returns: {
          week_end: string;
          week_number: number;
          week_start: string;
          week_year: number;
        }[];
      };
      get_riga_week_boundaries_backup_v1: {
        Args: { input_date?: string };
        Returns: {
          week_end: string;
          week_number: number;
          week_start: string;
          week_year: number;
        }[];
      };
      get_riga_week_boundaries_v2: {
        Args: { input_date?: string; p_cutoff?: string };
        Returns: {
          week_end: string;
          week_number: number;
          week_start: string;
          week_year: number;
        }[];
      };
      get_solo_report_week_v1: {
        Args: { input_date?: string };
        Returns: {
          week_end: string;
          week_number: number;
          week_start: string;
          week_year: number;
        }[];
      };
      get_student_progress_overview: {
        Args: Record<PropertyKey, never>;
        Returns: {
          days_since_last_activity: number;
          health_status: string;
          last_report_at: string;
          last_task_completed_at: string;
          member_count: number;
          tasks_approved: number;
          tasks_in_progress: number;
          tasks_not_started: number;
          tasks_pending_review: number;
          team_id: string;
          team_name: string;
          team_status: string;
          total_team_xp: number;
          weekly_reports_count: number;
        }[];
      };
      get_student_progress_overview_v2: {
        Args: Record<PropertyKey, never>;
        Returns: {
          avg_xp_per_member: number;
          days_since_last_xp: number;
          health_status: string;
          last_report_at: string;
          last_task_completed_at: string;
          last_xp_gain_at: string;
          member_count: number;
          tasks_approved: number;
          tasks_in_progress: number;
          tasks_not_started: number;
          tasks_pending_review: number;
          team_description: string;
          team_id: string;
          team_name: string;
          team_status: string;
          total_team_xp: number;
          weekly_reports_count: number;
        }[];
      };
      get_students_health_overview_v2: {
        Args: Record<PropertyKey, never>;
        Returns: {
          days_since_last_active: number;
          email: string;
          full_name: string;
          health_status: string;
          last_active_at: string;
          last_report_at: string;
          last_sign_in_at: string;
          last_transaction_at: string;
          role: string;
          team_id: string;
          team_name: string;
          total_xp: number;
          user_id: string;
        }[];
      };
      get_students_health_overview_v2_backup_v1: {
        Args: Record<PropertyKey, never>;
        Returns: {
          days_since_last_active: number;
          email: string;
          full_name: string;
          health_status: string;
          last_active_at: string;
          last_report_at: string;
          last_sign_in_at: string;
          last_transaction_at: string;
          role: string;
          team_id: string;
          team_name: string;
          total_xp: number;
          user_id: string;
        }[];
      };
      get_task_history: {
        Args: { p_progress_id: string };
        Returns: {
          description: string;
          event_timestamp: string;
          event_type: string;
          id: string;
          metadata: Json;
          user_email: string;
          user_id: string;
          user_name: string;
        }[];
      };
      get_task_submission_draft_v1: {
        Args: { p_progress_id: string };
        Returns: Json;
      };
      get_task_templates_for_admin: {
        Args: {
          p_category?: Database["public"]["Enums"]["task_category_type"];
          p_limit?: number;
          p_offset?: number;
          p_search_term?: string;
        };
        Returns: {
          auto_assign_to_new_teams: boolean;
          base_points_reward: number;
          base_xp_reward: number;
          category: Database["public"]["Enums"]["task_category_type"];
          created_at: string;
          description: string;
          difficulty_level: number;
          id: string;
          is_active: boolean;
          priority: Database["public"]["Enums"]["task_priority_type"];
          requires_review: boolean;
          teams_assigned: number;
          teams_completed: number;
          teams_in_progress: number;
          template_code: string;
          title: string;
          updated_at: string;
        }[];
      };
      get_task_update_impact: { Args: { p_task_id: string }; Returns: Json };
      get_tasks_available_for_review: {
        Args: { p_team_id?: string };
        Returns: {
          assignee_name: string;
          credits_reward: number;
          description: string;
          priority: Database["public"]["Enums"]["task_priority_type"];
          submission_preview: Json;
          submitted_at: string;
          task_id: string;
          team_id: string;
          team_name: string;
          title: string;
          xp_reward: number;
        }[];
      };
      get_tasks_by_achievement: {
        Args: { p_achievement_id?: string; p_team_id?: string };
        Returns: {
          achievement_id: string;
          achievement_name: string;
          assigned_at: string;
          assigned_to_user_id: string;
          assignee_avatar_url: string;
          assignee_name: string;
          base_points_reward: number;
          base_xp_reward: number;
          category: string;
          completed_at: string;
          description: string;
          difficulty_level: number;
          is_available: boolean;
          progress_id: string;
          started_at: string;
          status: string;
          task_id: string;
          title: string;
        }[];
      };
      get_team_achievement_dashboard: {
        Args: { p_team_id: string; p_user_id: string };
        Returns: {
          achievements: Json;
          achievements_unlocked: boolean;
          client_meetings: Json;
          client_meetings_count: number;
          tasks: Json;
        }[];
      };
      get_team_achievement_dashboard_v2: {
        Args: { p_team_id: string; p_user_id: string };
        Returns: {
          achievements: Json;
          achievements_unlocked: boolean;
          client_meetings: Json;
          client_meetings_count: number;
          stage_unlock_percent: number;
          tasks: Json;
        }[];
      };
      get_team_client_meetings_secure: {
        Args: { p_team_id: string; p_user_id: string };
        Returns: {
          call_type: string;
          cancelled_at: string;
          client_name: string;
          client_type: string;
          completed_at: string;
          created_at: string;
          how_it_went: string;
          id: string;
          is_client_name_masked: boolean;
          meeting_data: Json;
          new_things_learned: string;
          responsible_user_id: string;
          status: string;
          user_avatar_url: string;
          user_id: string;
          user_name: string;
        }[];
      };
      get_team_leaderboard_data: {
        Args: {
          p_limit?: number;
          p_week_number?: number;
          p_week_year?: number;
        };
        Returns: {
          meetings_change: number;
          meetings_count: number;
          member_count: number;
          points_change: number;
          rank_change: number;
          rank_position: number;
          tasks_change: number;
          tasks_completed: number;
          team_id: string;
          team_logo_url: string;
          team_name: string;
          total_points: number;
          total_xp: number;
          xp_change: number;
          xp_per_member: number;
        }[];
      };
      get_team_meetings: {
        Args: { p_team_id: string };
        Returns: {
          call_type: string;
          cancelled_at: string;
          client_name: string;
          client_type: string;
          completed_at: string;
          created_at: string;
          how_it_went: string;
          id: string;
          meeting_date: string;
          new_things_learned: string;
          responsible_user_avatar: string;
          responsible_user_id: string;
          responsible_user_name: string;
          status: string;
        }[];
      };
      get_team_progress_details: { Args: { p_team_id: string }; Returns: Json };
      get_team_progress_details_backup_v1: {
        Args: { p_team_id: string };
        Returns: Json;
      };
      get_team_stats_combined: {
        Args: { p_team_id: string };
        Returns: {
          points_earned: number;
          points_invested: number;
          xp_earned: number;
        }[];
      };
      get_team_strikes: {
        Args: { p_team_id: string };
        Returns: {
          created_at: string;
          description: string;
          explanation: string;
          id: string;
          points_penalty: number;
          reason: string;
          rejection_reason: string;
          status: string;
          strike_date: string;
          team_id: string;
          user_id: string;
          user_name: string;
          xp_penalty: number;
        }[];
      };
      get_team_tasks_enhanced: {
        Args: { p_team_id: string };
        Returns: {
          assigned_at: string;
          assigned_to_user_id: string;
          assignee_name: string;
          category: string;
          description: string;
          is_available: boolean;
          prerequisites_met: boolean;
          priority: Database["public"]["Enums"]["task_priority_type"];
          requires_review: boolean;
          sort_order: number;
          status: Database["public"]["Enums"]["task_status_type"];
          task_id: string;
          template_code: string;
          title: string;
          xp_reward: number;
        }[];
      };
      get_team_tasks_from_progress: {
        Args: { p_team_id: string };
        Returns: {
          assigned_to_user_id: string;
          assignee_name: string;
          base_points_reward: number;
          base_xp_reward: number;
          category: Database["public"]["Enums"]["task_category_type"];
          completed_at: string;
          created_at: string;
          description: string;
          difficulty_level: number;
          progress_id: string;
          started_at: string;
          status: Database["public"]["Enums"]["task_status_type"];
          task_id: string;
          title: string;
        }[];
      };
      get_team_tasks_simple: {
        Args: { p_team_id: string };
        Returns: {
          assigned_at: string;
          assigned_to_user_id: string;
          assignee_avatar_url: string;
          assignee_name: string;
          base_xp_reward: number;
          category: Database["public"]["Enums"]["task_category_type"];
          completed_at: string;
          deliverables: string[];
          description: string;
          detailed_instructions: string;
          difficulty_level: number;
          is_available: boolean;
          learning_objectives: string[];
          peer_review_criteria: Json;
          priority: Database["public"]["Enums"]["task_priority_type"];
          progress_id: string;
          resources: Json;
          started_at: string;
          status: Database["public"]["Enums"]["task_status_type"];
          task_id: string;
          tips_content: Json;
          title: string;
        }[];
      };
      get_team_tasks_visible: {
        Args: { p_team_id: string; p_user_id?: string };
        Returns: {
          achievement_id: string;
          achievement_name: string;
          assigned_at: string;
          assigned_to_user_id: string;
          assignee_avatar_url: string;
          assignee_name: string;
          base_points_reward: number;
          base_xp_reward: number;
          category: string;
          completed_at: string;
          deliverables: string;
          detailed_instructions: string;
          difficulty_level: number;
          estimated_hours: number;
          is_available: boolean;
          is_confidential: boolean;
          learning_objectives: string;
          peer_review_criteria: string;
          priority: string;
          progress_id: string;
          progress_status: Database["public"]["Enums"]["task_status_type"];
          resources: string;
          reviewer_notes: string;
          sort_order: number;
          started_at: string;
          task_description: string;
          task_id: string;
          task_title: string;
          tips_content: string;
        }[];
      };
      get_team_tasks_visible_v2: {
        Args: { p_team_id: string; p_user_id?: string };
        Returns: {
          achievement_id: string;
          achievement_name: string;
          assigned_at: string;
          assigned_to_user_id: string;
          assignee_avatar_url: string;
          assignee_name: string;
          base_points_reward: number;
          base_xp_reward: number;
          category: string;
          completed_at: string;
          deliverables: string;
          detailed_instructions: string;
          difficulty_level: number;
          estimated_hours: number;
          is_available: boolean;
          is_confidential: boolean;
          is_mandatory: boolean;
          learning_objectives: string;
          peer_review_criteria: string;
          priority: string;
          progress_id: string;
          progress_status: Database["public"]["Enums"]["task_status_type"];
          resources: string;
          reviewer_notes: string;
          sort_order: number;
          stage_locked: boolean;
          stage_number: number;
          started_at: string;
          task_description: string;
          task_id: string;
          task_title: string;
          template_code: string;
          tips_content: string;
        }[];
      };
      get_team_tasks_with_availability: {
        Args: { p_team_id: string };
        Returns: {
          assigned_at: string;
          assigned_to_user_id: string;
          assignee_avatar_url: string;
          assignee_name: string;
          category: string;
          completed_at: string;
          created_at: string;
          credits_reward: number;
          description: string;
          difficulty_level: number;
          estimated_hours: number;
          is_available: boolean;
          prerequisites_met: boolean;
          priority: Database["public"]["Enums"]["task_priority_type"];
          requires_review: boolean;
          review_instructions: string;
          sort_order: number;
          started_at: string;
          status: Database["public"]["Enums"]["task_status_type"];
          task_id: string;
          template_code: string;
          template_id: string;
          title: string;
          updated_at: string;
          xp_reward: number;
        }[];
      };
      get_team_weekly_status: {
        Args: { p_team_id: string };
        Returns: {
          has_submitted: boolean;
          submitted_at: string;
          user_avatar_url: string;
          user_email: string;
          user_id: string;
          user_name: string;
        }[];
      };
      get_teams_with_stats: {
        Args: Record<PropertyKey, never>;
        Returns: {
          created_at: string;
          id: string;
          meetings_count: number;
          member_count: number;
          name: string;
          status: Database["public"]["Enums"]["status_state"];
          tasks_completed: number;
          total_points: number;
        }[];
      };
      get_teams_with_stats_v2: {
        Args: Record<PropertyKey, never>;
        Returns: {
          archived_at: string;
          batch_id: string;
          batch_name: string;
          created_at: string;
          id: string;
          meetings_count: number;
          member_count: number;
          name: string;
          status: Database["public"]["Enums"]["status_state"];
          tasks_completed: number;
          total_points: number;
        }[];
      };
      get_teams_with_stats_v2_backup_v1: {
        Args: Record<PropertyKey, never>;
        Returns: {
          archived_at: string;
          batch_id: string;
          batch_name: string;
          created_at: string;
          id: string;
          meetings_count: number;
          member_count: number;
          name: string;
          status: Database["public"]["Enums"]["status_state"];
          tasks_completed: number;
          total_points: number;
        }[];
      };
      get_teams_xp_earned_v1: {
        Args: { p_team_ids: string[] };
        Returns: {
          team_id: string;
          xp_earned: number;
        }[];
      };
      get_top_teams_with_xp: {
        Args: { team_limit?: number };
        Returns: {
          id: string;
          name: string;
          team_points: number;
          total_xp: number;
        }[];
      };
      get_user_achievement_progress: {
        Args: { p_user_id: string };
        Returns: {
          achievement_description: string;
          achievement_icon: string;
          achievement_id: string;
          achievement_name: string;
          color_theme: string;
          completed_tasks: number;
          is_completed: boolean;
          points_reward: number;
          sort_order: number;
          status: string;
          total_tasks: number;
          xp_reward: number;
        }[];
      };
      get_user_achievement_progress_backup_v1: {
        Args: { p_user_id: string };
        Returns: {
          achievement_description: string;
          achievement_icon: string;
          achievement_id: string;
          achievement_name: string;
          color_theme: string;
          completed_tasks: number;
          is_completed: boolean;
          points_reward: number;
          sort_order: number;
          status: string;
          total_tasks: number;
          xp_reward: number;
        }[];
      };
      get_user_achievement_progress_v2: {
        Args: { p_user_id: string };
        Returns: {
          achievement_description: string;
          achievement_icon: string;
          achievement_id: string;
          achievement_name: string;
          always_unlocked: boolean;
          color_theme: string;
          completed_tasks: number;
          is_completed: boolean;
          is_unlocked: boolean;
          points_reward: number;
          sort_order: number;
          status: string;
          total_tasks: number;
          xp_reward: number;
        }[];
      };
      get_user_individual_tasks: {
        Args: { p_user_id: string };
        Returns: {
          base_points_reward: number;
          base_xp_reward: number;
          category: Database["public"]["Enums"]["task_category_type"];
          completed_at: string;
          created_at: string;
          description: string;
          difficulty_level: number;
          progress_id: string;
          started_at: string;
          status: Database["public"]["Enums"]["task_status_type"];
          submission_data: Json;
          task_id: string;
          title: string;
        }[];
      };
      get_user_individual_tasks_backup_v1: {
        Args: { p_user_id: string };
        Returns: {
          base_points_reward: number;
          base_xp_reward: number;
          category: Database["public"]["Enums"]["task_category_type"];
          completed_at: string;
          created_at: string;
          description: string;
          difficulty_level: number;
          progress_id: string;
          started_at: string;
          status: Database["public"]["Enums"]["task_status_type"];
          submission_data: Json;
          task_id: string;
          title: string;
        }[];
      };
      get_user_pending_tasks: {
        Args: { p_limit?: number; p_user_id: string };
        Returns: {
          due_date: string;
          task_id: string;
          task_name: string;
          task_status: string;
          team_name: string;
        }[];
      };
      get_user_profile_card_v1: { Args: { p_user_id: string }; Returns: Json };
      get_user_profile_card_v2: { Args: { p_user_id: string }; Returns: Json };
      get_user_progress_details: { Args: { p_user_id: string }; Returns: Json };
      get_user_progress_details_backup_v1: {
        Args: { p_user_id: string };
        Returns: Json;
      };
      get_user_tasks_visible: {
        Args: { p_user_id: string };
        Returns: {
          achievement_id: string;
          achievement_name: string;
          assigned_at: string;
          assigned_to_user_id: string;
          assignee_avatar_url: string;
          assignee_name: string;
          base_points_reward: number;
          base_xp_reward: number;
          category: Database["public"]["Enums"]["task_category_type"];
          completed_at: string;
          deliverables: string;
          detailed_instructions: string;
          difficulty_level: number;
          estimated_hours: number;
          is_available: boolean;
          learning_objectives: string;
          peer_review_criteria: string;
          priority: Database["public"]["Enums"]["task_priority_type"];
          progress_id: string;
          progress_status: Database["public"]["Enums"]["task_status_type"];
          resources: string;
          reviewer_notes: string;
          sort_order: number;
          started_at: string;
          task_description: string;
          task_id: string;
          task_title: string;
          tips_content: string;
        }[];
      };
      get_user_tasks_visible_v2: {
        Args: { p_user_id: string };
        Returns: {
          achievement_id: string;
          achievement_name: string;
          assigned_at: string;
          assigned_to_user_id: string;
          assignee_avatar_url: string;
          assignee_name: string;
          base_points_reward: number;
          base_xp_reward: number;
          category: Database["public"]["Enums"]["task_category_type"];
          completed_at: string;
          deliverables: string;
          detailed_instructions: string;
          difficulty_level: number;
          estimated_hours: number;
          is_available: boolean;
          learning_objectives: string;
          peer_review_criteria: string;
          phase_locked: boolean;
          priority: Database["public"]["Enums"]["task_priority_type"];
          progress_id: string;
          progress_status: Database["public"]["Enums"]["task_status_type"];
          resources: string;
          reviewer_notes: string;
          sort_order: number;
          started_at: string;
          task_description: string;
          task_id: string;
          task_title: string;
          tips_content: string;
        }[];
      };
      get_user_tasks_with_feedback: {
        Args: { p_user_id: string };
        Returns: {
          assigned_at: string;
          base_points_reward: number;
          base_xp_reward: number;
          completed_at: string;
          description: string;
          difficulty_level: number;
          peer_review_feedback: string;
          progress_id: string;
          reviewer_avatar_url: string;
          reviewer_name: string;
          status: Database["public"]["Enums"]["task_status_type"];
          team_name: string;
          title: string;
        }[];
      };
      get_user_tasks_with_feedback_backup_v1: {
        Args: { p_user_id: string };
        Returns: {
          assigned_at: string;
          base_points_reward: number;
          base_xp_reward: number;
          completed_at: string;
          description: string;
          difficulty_level: number;
          peer_review_feedback: string;
          progress_id: string;
          reviewer_avatar_url: string;
          reviewer_name: string;
          status: Database["public"]["Enums"]["task_status_type"];
          team_name: string;
          title: string;
        }[];
      };
      get_user_weekly_streaks: {
        Args: { p_user_ids: string[] };
        Returns: {
          streak_type: string;
          streak_weeks: number;
          user_id: string;
        }[];
      };
      get_users_for_filter: {
        Args: { p_include_archived?: boolean };
        Returns: {
          email: string;
          id: string;
          name: string;
        }[];
      };
      get_v5_upmark_factor: {
        Args: { p_member_count: number };
        Returns: number;
      };
      get_weekly_report_email_recipients_v1: {
        Args: { p_kind: string; p_test_emails?: string[] };
        Returns: {
          context: string;
          due_label: string;
          email: string;
          kind: string;
          name: string;
          team_name: string;
          user_id: string;
          week_number: number;
          week_year: number;
        }[];
      };
      get_weekly_report_email_recipients_v1_backup_v1: {
        Args: { p_kind: string; p_test_emails?: string[] };
        Returns: {
          context: string;
          due_label: string;
          email: string;
          kind: string;
          name: string;
          team_name: string;
          user_id: string;
          week_number: number;
          week_year: number;
        }[];
      };
      get_weekly_report_email_recipients_v1_backup_v2: {
        Args: { p_kind: string; p_test_emails?: string[] };
        Returns: {
          context: string;
          due_label: string;
          email: string;
          kind: string;
          name: string;
          team_name: string;
          user_id: string;
          week_number: number;
          week_year: number;
        }[];
      };
      get_weekly_report_email_recipients_v1_backup_v3: {
        Args: { p_kind: string; p_test_emails?: string[] };
        Returns: {
          context: string;
          due_label: string;
          email: string;
          kind: string;
          name: string;
          team_name: string;
          user_id: string;
          week_number: number;
          week_year: number;
        }[];
      };
      has_user_submitted_this_week: {
        Args: { p_team_id: string; p_user_id: string };
        Returns: boolean;
      };
      hook_restrict_signup: { Args: { event: Json }; Returns: Json };
      increment_team_member_count: {
        Args: { team_id: string };
        Returns: undefined;
      };
      increment_team_member_count_backup_v1: {
        Args: { team_id: string };
        Returns: undefined;
      };
      increment_user_points: {
        Args: { p_amount: number; p_user_id: string };
        Returns: number;
      };
      is_admin_v1: { Args: Record<PropertyKey, never>; Returns: boolean };
      is_task_recurring: { Args: { task_id: string }; Returns: boolean };
      journey_enabled_v1: { Args: { p_journey: string }; Returns: boolean };
      leave_team_v1: { Args: Record<PropertyKey, never>; Returns: Json };
      mark_all_notifications_seen: {
        Args: { user_id_param: string };
        Returns: number;
      };
      mark_notification_read: {
        Args: { p_notification_id: string; p_user_id: string };
        Returns: boolean;
      };
      my_journey_phase_unlocked_v1: {
        Args: { p_achievement_id: string; p_user_id: string };
        Returns: boolean;
      };
      my_journey_phase_unlocked_v1_backup_v1: {
        Args: { p_achievement_id: string; p_user_id: string };
        Returns: boolean;
      };
      parse_review_instructions_to_criteria: {
        Args: { review_text: string };
        Returns: Json;
      };
      program_attendance_upsert_v1: { Args: { p_rows: Json }; Returns: Json };
      program_data_issue_fix_v1: {
        Args: { p_fixes: Json; p_run_id: string };
        Returns: number;
      };
      program_data_issue_replace_v1: {
        Args: { p_issues: Json; p_run_id: string };
        Returns: number;
      };
      program_data_issue_resolve_v1: {
        Args: { p_id: number; p_resolved?: boolean };
        Returns: Json;
      };
      program_explain_inputs_v1: { Args: { p_run_id: string }; Returns: Json };
      program_explanations_write_v1: {
        Args: { p_rows: Json; p_run_id: string };
        Returns: number;
      };
      program_kick_run_v1: { Args: { p_kind?: string }; Returns: undefined };
      program_request_sheet_refresh_v1: {
        Args: Record<PropertyKey, never>;
        Returns: number;
      };
      program_run_digest_v1: { Args: { p_run_id?: string }; Returns: Json };
      program_run_finish_v1: {
        Args: {
          p_error?: string;
          p_run_id: string;
          p_slack_message?: string;
          p_snapshot_date?: string;
          p_status: string;
        };
        Returns: undefined;
      };
      program_run_mark_posted_v1: {
        Args: { p_run_id: string };
        Returns: string;
      };
      program_run_start_v1: {
        Args: { p_kind: string; p_triggered_by?: string };
        Returns: string;
      };
      program_run_step_v1: {
        Args: { p_run_id: string; p_step: Json };
        Returns: undefined;
      };
      program_snapshot_upsert_v1: {
        Args: { p_kind: string; p_rows: Json; p_snapshot_date: string };
        Returns: Json;
      };
      program_student_tracks_v1: {
        Args: Record<PropertyKey, never>;
        Returns: Json;
      };
      program_verdicts_write_v1: {
        Args: { p_run_id: string; p_snapshot_date: string };
        Returns: Json;
      };
      program_watchdog_v1: {
        Args: Record<PropertyKey, never>;
        Returns: undefined;
      };
      qwasar_student_track_upsert_v1: { Args: { p_rows: Json }; Returns: Json };
      qwasar_student_track_upsert_v1_backup_v1: {
        Args: { p_rows: Json };
        Returns: Json;
      };
      reassign_task: {
        Args: {
          p_new_user_id: string;
          p_progress_id: string;
          p_reassigned_by_user_id: string;
        };
        Returns: {
          message: string;
          success: boolean;
        }[];
      };
      reassign_task_backup_v1: {
        Args: {
          p_new_user_id: string;
          p_progress_id: string;
          p_reassigned_by_user_id: string;
        };
        Returns: {
          message: string;
          success: boolean;
        }[];
      };
      release_stale_peer_reviews_v1: {
        Args: { p_max_age?: string };
        Returns: number;
      };
      remove_team_member_v2: {
        Args: { p_team_id: string; p_user_id: string };
        Returns: undefined;
      };
      remove_team_member_v2_backup_v1: {
        Args: { p_team_id: string; p_user_id: string };
        Returns: undefined;
      };
      reopen_batch_v1: { Args: { p_batch_id: string }; Returns: Json };
      reset_available_recurring_tasks: {
        Args: Record<PropertyKey, never>;
        Returns: {
          reset_count: number;
          task_id: string;
          task_title: string;
        }[];
      };
      reset_available_recurring_tasks_backup_v2: {
        Args: Record<PropertyKey, never>;
        Returns: {
          task_id: string;
          task_title: string;
        }[];
      };
      respond_team_invitation_v1: {
        Args: { p_accept: boolean; p_invitation_id: string };
        Returns: Json;
      };
      resubmit_task_for_review: { Args: { p_task_id: string }; Returns: Json };
      resubmit_task_for_review_backup_v1: {
        Args: { p_task_id: string };
        Returns: Json;
      };
      resubmit_task_for_review_backup_v2: {
        Args: { p_task_id: string };
        Returns: Json;
      };
      retry_rejected_task: { Args: { p_task_id: string }; Returns: Json };
      save_meeting_draft: {
        Args: {
          p_call_type?: string;
          p_client_name: string;
          p_client_type?: string;
          p_how_it_went?: string;
          p_meeting_data?: Json;
          p_new_things_learned?: string;
          p_responsible_user_id: string;
          p_team_id: string;
        };
        Returns: Json;
      };
      save_task_submission_draft_v1: {
        Args: { p_draft: Json; p_progress_id: string };
        Returns: Json;
      };
      save_weekly_report_draft: {
        Args: {
          p_submission_data: Json;
          p_team_id: string;
          p_user_id: string;
          p_week_end_date: string;
          p_week_number: number;
          p_week_start_date: string;
          p_week_year: number;
        };
        Returns: Json;
      };
      scholarship_attach_batch: {
        Args: { p_batch_token: string; p_ids: string[] };
        Returns: number;
      };
      scholarship_attach_return_token: {
        Args: { p_id: string; p_return_token: string };
        Returns: {
          agreement_type: Database["public"]["Enums"]["scholarship_agreement_type"];
          archived_at: string | null;
          callback_ref: string | null;
          created_at: string;
          dokobit_auth_token: string | null;
          dokobit_batch_token: string | null;
          dokobit_school_signer_token: string | null;
          dokobit_signer_token: string | null;
          dokobit_signing_token: string | null;
          expires_at: string;
          id: string;
          identity_verified_at: string | null;
          language: Database["public"]["Enums"]["scholarship_agreement_language"];
          recipient_address: string | null;
          recipient_birthdate: string | null;
          recipient_email: string | null;
          recipient_phone: string | null;
          school_signed_at: string | null;
          signed_doc_path: string | null;
          signer_country_code: string | null;
          signer_name: string | null;
          signer_personal_code: string | null;
          signer_surname: string | null;
          status: Database["public"]["Enums"]["scholarship_agreement_status"];
          status_reason: string | null;
          student_signed_at: string | null;
          unsigned_pdf_path: string | null;
          updated_at: string;
        };
        SetofOptions: {
          from: "*";
          to: "scholarship_agreements";
          isOneToOne: true;
          isSetofReturn: false;
        };
      };
      scholarship_cancel: {
        Args: { p_id: string; p_reason: string };
        Returns: {
          agreement_type: Database["public"]["Enums"]["scholarship_agreement_type"];
          archived_at: string | null;
          callback_ref: string | null;
          created_at: string;
          dokobit_auth_token: string | null;
          dokobit_batch_token: string | null;
          dokobit_school_signer_token: string | null;
          dokobit_signer_token: string | null;
          dokobit_signing_token: string | null;
          expires_at: string;
          id: string;
          identity_verified_at: string | null;
          language: Database["public"]["Enums"]["scholarship_agreement_language"];
          recipient_address: string | null;
          recipient_birthdate: string | null;
          recipient_email: string | null;
          recipient_phone: string | null;
          school_signed_at: string | null;
          signed_doc_path: string | null;
          signer_country_code: string | null;
          signer_name: string | null;
          signer_personal_code: string | null;
          signer_surname: string | null;
          status: Database["public"]["Enums"]["scholarship_agreement_status"];
          status_reason: string | null;
          student_signed_at: string | null;
          unsigned_pdf_path: string | null;
          updated_at: string;
        };
        SetofOptions: {
          from: "*";
          to: "scholarship_agreements";
          isOneToOne: true;
          isSetofReturn: false;
        };
      };
      scholarship_expire_pending: {
        Args: Record<PropertyKey, never>;
        Returns: number;
      };
      scholarship_expire_pending_backup_v1: {
        Args: Record<PropertyKey, never>;
        Returns: number;
      };
      scholarship_minimize_archived: {
        Args: { p_id: string };
        Returns: {
          agreement_type: Database["public"]["Enums"]["scholarship_agreement_type"];
          archived_at: string | null;
          callback_ref: string | null;
          created_at: string;
          dokobit_auth_token: string | null;
          dokobit_batch_token: string | null;
          dokobit_school_signer_token: string | null;
          dokobit_signer_token: string | null;
          dokobit_signing_token: string | null;
          expires_at: string;
          id: string;
          identity_verified_at: string | null;
          language: Database["public"]["Enums"]["scholarship_agreement_language"];
          recipient_address: string | null;
          recipient_birthdate: string | null;
          recipient_email: string | null;
          recipient_phone: string | null;
          school_signed_at: string | null;
          signed_doc_path: string | null;
          signer_country_code: string | null;
          signer_name: string | null;
          signer_personal_code: string | null;
          signer_surname: string | null;
          status: Database["public"]["Enums"]["scholarship_agreement_status"];
          status_reason: string | null;
          student_signed_at: string | null;
          unsigned_pdf_path: string | null;
          updated_at: string;
        };
        SetofOptions: {
          from: "*";
          to: "scholarship_agreements";
          isOneToOne: true;
          isSetofReturn: false;
        };
      };
      scholarship_record_archived: {
        Args: { p_id: string; p_signed_doc_path: string };
        Returns: {
          agreement_type: Database["public"]["Enums"]["scholarship_agreement_type"];
          archived_at: string | null;
          callback_ref: string | null;
          created_at: string;
          dokobit_auth_token: string | null;
          dokobit_batch_token: string | null;
          dokobit_school_signer_token: string | null;
          dokobit_signer_token: string | null;
          dokobit_signing_token: string | null;
          expires_at: string;
          id: string;
          identity_verified_at: string | null;
          language: Database["public"]["Enums"]["scholarship_agreement_language"];
          recipient_address: string | null;
          recipient_birthdate: string | null;
          recipient_email: string | null;
          recipient_phone: string | null;
          school_signed_at: string | null;
          signed_doc_path: string | null;
          signer_country_code: string | null;
          signer_name: string | null;
          signer_personal_code: string | null;
          signer_surname: string | null;
          status: Database["public"]["Enums"]["scholarship_agreement_status"];
          status_reason: string | null;
          student_signed_at: string | null;
          unsigned_pdf_path: string | null;
          updated_at: string;
        };
        SetofOptions: {
          from: "*";
          to: "scholarship_agreements";
          isOneToOne: true;
          isSetofReturn: false;
        };
      };
      scholarship_record_event: {
        Args: {
          p_event_type: Database["public"]["Enums"]["scholarship_event_type"];
          p_id: string;
          p_payload: Json;
        };
        Returns: undefined;
      };
      scholarship_record_identity: {
        Args: {
          p_country_code: string;
          p_dokobit_auth_token: string;
          p_name: string;
          p_personal_code: string;
          p_surname: string;
        };
        Returns: {
          agreement_type: Database["public"]["Enums"]["scholarship_agreement_type"];
          archived_at: string | null;
          callback_ref: string | null;
          created_at: string;
          dokobit_auth_token: string | null;
          dokobit_batch_token: string | null;
          dokobit_school_signer_token: string | null;
          dokobit_signer_token: string | null;
          dokobit_signing_token: string | null;
          expires_at: string;
          id: string;
          identity_verified_at: string | null;
          language: Database["public"]["Enums"]["scholarship_agreement_language"];
          recipient_address: string | null;
          recipient_birthdate: string | null;
          recipient_email: string | null;
          recipient_phone: string | null;
          school_signed_at: string | null;
          signed_doc_path: string | null;
          signer_country_code: string | null;
          signer_name: string | null;
          signer_personal_code: string | null;
          signer_surname: string | null;
          status: Database["public"]["Enums"]["scholarship_agreement_status"];
          status_reason: string | null;
          student_signed_at: string | null;
          unsigned_pdf_path: string | null;
          updated_at: string;
        };
        SetofOptions: {
          from: "*";
          to: "scholarship_agreements";
          isOneToOne: true;
          isSetofReturn: false;
        };
      };
      scholarship_record_school_signed: {
        Args: { p_signing_token: string };
        Returns: {
          agreement_type: Database["public"]["Enums"]["scholarship_agreement_type"];
          archived_at: string | null;
          callback_ref: string | null;
          created_at: string;
          dokobit_auth_token: string | null;
          dokobit_batch_token: string | null;
          dokobit_school_signer_token: string | null;
          dokobit_signer_token: string | null;
          dokobit_signing_token: string | null;
          expires_at: string;
          id: string;
          identity_verified_at: string | null;
          language: Database["public"]["Enums"]["scholarship_agreement_language"];
          recipient_address: string | null;
          recipient_birthdate: string | null;
          recipient_email: string | null;
          recipient_phone: string | null;
          school_signed_at: string | null;
          signed_doc_path: string | null;
          signer_country_code: string | null;
          signer_name: string | null;
          signer_personal_code: string | null;
          signer_surname: string | null;
          status: Database["public"]["Enums"]["scholarship_agreement_status"];
          status_reason: string | null;
          student_signed_at: string | null;
          unsigned_pdf_path: string | null;
          updated_at: string;
        };
        SetofOptions: {
          from: "*";
          to: "scholarship_agreements";
          isOneToOne: true;
          isSetofReturn: false;
        };
      };
      scholarship_record_school_signer: {
        Args: { p_id: string; p_school_signer_token: string };
        Returns: {
          agreement_type: Database["public"]["Enums"]["scholarship_agreement_type"];
          archived_at: string | null;
          callback_ref: string | null;
          created_at: string;
          dokobit_auth_token: string | null;
          dokobit_batch_token: string | null;
          dokobit_school_signer_token: string | null;
          dokobit_signer_token: string | null;
          dokobit_signing_token: string | null;
          expires_at: string;
          id: string;
          identity_verified_at: string | null;
          language: Database["public"]["Enums"]["scholarship_agreement_language"];
          recipient_address: string | null;
          recipient_birthdate: string | null;
          recipient_email: string | null;
          recipient_phone: string | null;
          school_signed_at: string | null;
          signed_doc_path: string | null;
          signer_country_code: string | null;
          signer_name: string | null;
          signer_personal_code: string | null;
          signer_surname: string | null;
          status: Database["public"]["Enums"]["scholarship_agreement_status"];
          status_reason: string | null;
          student_signed_at: string | null;
          unsigned_pdf_path: string | null;
          updated_at: string;
        };
        SetofOptions: {
          from: "*";
          to: "scholarship_agreements";
          isOneToOne: true;
          isSetofReturn: false;
        };
      };
      scholarship_record_signer_signed: {
        Args: { p_signing_token: string };
        Returns: {
          agreement_type: Database["public"]["Enums"]["scholarship_agreement_type"];
          archived_at: string | null;
          callback_ref: string | null;
          created_at: string;
          dokobit_auth_token: string | null;
          dokobit_batch_token: string | null;
          dokobit_school_signer_token: string | null;
          dokobit_signer_token: string | null;
          dokobit_signing_token: string | null;
          expires_at: string;
          id: string;
          identity_verified_at: string | null;
          language: Database["public"]["Enums"]["scholarship_agreement_language"];
          recipient_address: string | null;
          recipient_birthdate: string | null;
          recipient_email: string | null;
          recipient_phone: string | null;
          school_signed_at: string | null;
          signed_doc_path: string | null;
          signer_country_code: string | null;
          signer_name: string | null;
          signer_personal_code: string | null;
          signer_surname: string | null;
          status: Database["public"]["Enums"]["scholarship_agreement_status"];
          status_reason: string | null;
          student_signed_at: string | null;
          unsigned_pdf_path: string | null;
          updated_at: string;
        };
        SetofOptions: {
          from: "*";
          to: "scholarship_agreements";
          isOneToOne: true;
          isSetofReturn: false;
        };
      };
      scholarship_record_signing_session: {
        Args: {
          p_id: string;
          p_signer_token: string;
          p_signing_token: string;
          p_unsigned_pdf_path: string;
        };
        Returns: {
          agreement_type: Database["public"]["Enums"]["scholarship_agreement_type"];
          archived_at: string | null;
          callback_ref: string | null;
          created_at: string;
          dokobit_auth_token: string | null;
          dokobit_batch_token: string | null;
          dokobit_school_signer_token: string | null;
          dokobit_signer_token: string | null;
          dokobit_signing_token: string | null;
          expires_at: string;
          id: string;
          identity_verified_at: string | null;
          language: Database["public"]["Enums"]["scholarship_agreement_language"];
          recipient_address: string | null;
          recipient_birthdate: string | null;
          recipient_email: string | null;
          recipient_phone: string | null;
          school_signed_at: string | null;
          signed_doc_path: string | null;
          signer_country_code: string | null;
          signer_name: string | null;
          signer_personal_code: string | null;
          signer_surname: string | null;
          status: Database["public"]["Enums"]["scholarship_agreement_status"];
          status_reason: string | null;
          student_signed_at: string | null;
          unsigned_pdf_path: string | null;
          updated_at: string;
        };
        SetofOptions: {
          from: "*";
          to: "scholarship_agreements";
          isOneToOne: true;
          isSetofReturn: false;
        };
      };
      scholarship_record_signing_session_v2: {
        Args: {
          p_id: string;
          p_school_signer_token: string;
          p_signer_token: string;
          p_signing_token: string;
          p_unsigned_pdf_path: string;
        };
        Returns: {
          agreement_type: Database["public"]["Enums"]["scholarship_agreement_type"];
          archived_at: string | null;
          callback_ref: string | null;
          created_at: string;
          dokobit_auth_token: string | null;
          dokobit_batch_token: string | null;
          dokobit_school_signer_token: string | null;
          dokobit_signer_token: string | null;
          dokobit_signing_token: string | null;
          expires_at: string;
          id: string;
          identity_verified_at: string | null;
          language: Database["public"]["Enums"]["scholarship_agreement_language"];
          recipient_address: string | null;
          recipient_birthdate: string | null;
          recipient_email: string | null;
          recipient_phone: string | null;
          school_signed_at: string | null;
          signed_doc_path: string | null;
          signer_country_code: string | null;
          signer_name: string | null;
          signer_personal_code: string | null;
          signer_surname: string | null;
          status: Database["public"]["Enums"]["scholarship_agreement_status"];
          status_reason: string | null;
          student_signed_at: string | null;
          unsigned_pdf_path: string | null;
          updated_at: string;
        };
        SetofOptions: {
          from: "*";
          to: "scholarship_agreements";
          isOneToOne: true;
          isSetofReturn: false;
        };
      };
      scholarship_reset_for_retry: {
        Args: { p_id: string };
        Returns: {
          agreement_type: Database["public"]["Enums"]["scholarship_agreement_type"];
          archived_at: string | null;
          callback_ref: string | null;
          created_at: string;
          dokobit_auth_token: string | null;
          dokobit_batch_token: string | null;
          dokobit_school_signer_token: string | null;
          dokobit_signer_token: string | null;
          dokobit_signing_token: string | null;
          expires_at: string;
          id: string;
          identity_verified_at: string | null;
          language: Database["public"]["Enums"]["scholarship_agreement_language"];
          recipient_address: string | null;
          recipient_birthdate: string | null;
          recipient_email: string | null;
          recipient_phone: string | null;
          school_signed_at: string | null;
          signed_doc_path: string | null;
          signer_country_code: string | null;
          signer_name: string | null;
          signer_personal_code: string | null;
          signer_surname: string | null;
          status: Database["public"]["Enums"]["scholarship_agreement_status"];
          status_reason: string | null;
          student_signed_at: string | null;
          unsigned_pdf_path: string | null;
          updated_at: string;
        };
        SetofOptions: {
          from: "*";
          to: "scholarship_agreements";
          isOneToOne: true;
          isSetofReturn: false;
        };
      };
      scholarship_set_outcome_v1: {
        Args: {
          p_id: string;
          p_reason?: string;
          p_status: Database["public"]["Enums"]["scholarship_agreement_status"];
        };
        Returns: {
          agreement_type: Database["public"]["Enums"]["scholarship_agreement_type"];
          archived_at: string | null;
          callback_ref: string | null;
          created_at: string;
          dokobit_auth_token: string | null;
          dokobit_batch_token: string | null;
          dokobit_school_signer_token: string | null;
          dokobit_signer_token: string | null;
          dokobit_signing_token: string | null;
          expires_at: string;
          id: string;
          identity_verified_at: string | null;
          language: Database["public"]["Enums"]["scholarship_agreement_language"];
          recipient_address: string | null;
          recipient_birthdate: string | null;
          recipient_email: string | null;
          recipient_phone: string | null;
          school_signed_at: string | null;
          signed_doc_path: string | null;
          signer_country_code: string | null;
          signer_name: string | null;
          signer_personal_code: string | null;
          signer_surname: string | null;
          status: Database["public"]["Enums"]["scholarship_agreement_status"];
          status_reason: string | null;
          student_signed_at: string | null;
          unsigned_pdf_path: string | null;
          updated_at: string;
        };
        SetofOptions: {
          from: "*";
          to: "scholarship_agreements";
          isOneToOne: true;
          isSetofReturn: false;
        };
      };
      scholarship_submit_form: {
        Args: {
          p_address: string;
          p_dokobit_auth_token: string;
          p_email: string;
          p_expires_at: string;
          p_language: Database["public"]["Enums"]["scholarship_agreement_language"];
          p_phone: string;
          p_type: Database["public"]["Enums"]["scholarship_agreement_type"];
        };
        Returns: {
          agreement_type: Database["public"]["Enums"]["scholarship_agreement_type"];
          archived_at: string | null;
          callback_ref: string | null;
          created_at: string;
          dokobit_auth_token: string | null;
          dokobit_batch_token: string | null;
          dokobit_school_signer_token: string | null;
          dokobit_signer_token: string | null;
          dokobit_signing_token: string | null;
          expires_at: string;
          id: string;
          identity_verified_at: string | null;
          language: Database["public"]["Enums"]["scholarship_agreement_language"];
          recipient_address: string | null;
          recipient_birthdate: string | null;
          recipient_email: string | null;
          recipient_phone: string | null;
          school_signed_at: string | null;
          signed_doc_path: string | null;
          signer_country_code: string | null;
          signer_name: string | null;
          signer_personal_code: string | null;
          signer_surname: string | null;
          status: Database["public"]["Enums"]["scholarship_agreement_status"];
          status_reason: string | null;
          student_signed_at: string | null;
          unsigned_pdf_path: string | null;
          updated_at: string;
        };
        SetofOptions: {
          from: "*";
          to: "scholarship_agreements";
          isOneToOne: true;
          isSetofReturn: false;
        };
      };
      scholarship_submit_form_v2: {
        Args: {
          p_address: string;
          p_callback_ref: string;
          p_email: string;
          p_expires_at: string;
          p_language: Database["public"]["Enums"]["scholarship_agreement_language"];
          p_phone: string;
          p_type: Database["public"]["Enums"]["scholarship_agreement_type"];
        };
        Returns: {
          agreement_type: Database["public"]["Enums"]["scholarship_agreement_type"];
          archived_at: string | null;
          callback_ref: string | null;
          created_at: string;
          dokobit_auth_token: string | null;
          dokobit_batch_token: string | null;
          dokobit_school_signer_token: string | null;
          dokobit_signer_token: string | null;
          dokobit_signing_token: string | null;
          expires_at: string;
          id: string;
          identity_verified_at: string | null;
          language: Database["public"]["Enums"]["scholarship_agreement_language"];
          recipient_address: string | null;
          recipient_birthdate: string | null;
          recipient_email: string | null;
          recipient_phone: string | null;
          school_signed_at: string | null;
          signed_doc_path: string | null;
          signer_country_code: string | null;
          signer_name: string | null;
          signer_personal_code: string | null;
          signer_surname: string | null;
          status: Database["public"]["Enums"]["scholarship_agreement_status"];
          status_reason: string | null;
          student_signed_at: string | null;
          unsigned_pdf_path: string | null;
          updated_at: string;
        };
        SetofOptions: {
          from: "*";
          to: "scholarship_agreements";
          isOneToOne: true;
          isSetofReturn: false;
        };
      };
      scholarship_submit_form_v3: {
        Args: {
          p_address: string;
          p_birthdate?: string;
          p_callback_ref: string;
          p_email: string;
          p_expires_at: string;
          p_language: Database["public"]["Enums"]["scholarship_agreement_language"];
          p_phone: string;
          p_type: Database["public"]["Enums"]["scholarship_agreement_type"];
        };
        Returns: {
          agreement_type: Database["public"]["Enums"]["scholarship_agreement_type"];
          archived_at: string | null;
          callback_ref: string | null;
          created_at: string;
          dokobit_auth_token: string | null;
          dokobit_batch_token: string | null;
          dokobit_school_signer_token: string | null;
          dokobit_signer_token: string | null;
          dokobit_signing_token: string | null;
          expires_at: string;
          id: string;
          identity_verified_at: string | null;
          language: Database["public"]["Enums"]["scholarship_agreement_language"];
          recipient_address: string | null;
          recipient_birthdate: string | null;
          recipient_email: string | null;
          recipient_phone: string | null;
          school_signed_at: string | null;
          signed_doc_path: string | null;
          signer_country_code: string | null;
          signer_name: string | null;
          signer_personal_code: string | null;
          signer_surname: string | null;
          status: Database["public"]["Enums"]["scholarship_agreement_status"];
          status_reason: string | null;
          student_signed_at: string | null;
          unsigned_pdf_path: string | null;
          updated_at: string;
        };
        SetofOptions: {
          from: "*";
          to: "scholarship_agreements";
          isOneToOne: true;
          isSetofReturn: false;
        };
      };
      send_individual_weekly_report_reminders_v1: {
        Args: { p_kind: string };
        Returns: number;
      };
      send_individual_weekly_report_reminders_v1_backup_v1: {
        Args: { p_kind: string };
        Returns: number;
      };
      send_team_invitation_v1: {
        Args: { p_invited_user_id: string; p_team_id: string };
        Returns: Json;
      };
      send_weekly_report_reminders: {
        Args: Record<PropertyKey, never>;
        Returns: number;
      };
      send_weekly_report_reminders_backup_v1: {
        Args: Record<PropertyKey, never>;
        Returns: number;
      };
      send_weekly_report_reminders_backup_v2: {
        Args: Record<PropertyKey, never>;
        Returns: number;
      };
      send_weekly_report_reminders_backup_v3: {
        Args: Record<PropertyKey, never>;
        Returns: number;
      };
      send_weekly_report_reminders_backup_v4: {
        Args: Record<PropertyKey, never>;
        Returns: number;
      };
      send_weekly_report_reminders_sunday: {
        Args: Record<PropertyKey, never>;
        Returns: number;
      };
      send_weekly_report_reminders_sunday_backup_v1: {
        Args: Record<PropertyKey, never>;
        Returns: number;
      };
      send_weekly_report_reminders_sunday_backup_v2: {
        Args: Record<PropertyKey, never>;
        Returns: number;
      };
      send_weekly_report_reminders_sunday_backup_v3: {
        Args: Record<PropertyKey, never>;
        Returns: number;
      };
      send_weekly_report_reminders_sunday_backup_v4: {
        Args: Record<PropertyKey, never>;
        Returns: number;
      };
      set_platform_setting_v1: {
        Args: { p_key: string; p_value: Json };
        Returns: Json;
      };
      start_individual_task: { Args: { p_progress_id: string }; Returns: Json };
      start_recurring_task: {
        Args: {
          task_id_param: string;
          team_id_param: string;
          user_id_param: string;
        };
        Returns: {
          message: string;
          progress_id: string;
        }[];
      };
      start_recurring_task_backup: {
        Args: { p_task_id: string; p_team_id: string; p_user_id: string };
        Returns: string;
      };
      start_task: { Args: { p_task_id: string }; Returns: Json };
      submit_external_peer_review: {
        Args: {
          p_decision: string;
          p_feedback?: string;
          p_is_continuation?: boolean;
          p_progress_id: string;
        };
        Returns: Json;
      };
      submit_external_peer_review_backup_v2: {
        Args: {
          p_decision: string;
          p_feedback: string;
          p_is_continuation?: boolean;
          p_progress_id: string;
        };
        Returns: Json;
      };
      submit_external_peer_review_backup_v3: {
        Args: {
          p_decision: string;
          p_feedback?: string;
          p_is_continuation?: boolean;
          p_progress_id: string;
        };
        Returns: Json;
      };
      submit_external_peer_review_backup_v4: {
        Args: {
          p_decision: string;
          p_feedback?: string;
          p_is_continuation?: boolean;
          p_progress_id: string;
        };
        Returns: Json;
      };
      submit_external_peer_review_backup_v5: {
        Args: {
          p_decision: string;
          p_feedback?: string;
          p_is_continuation?: boolean;
          p_progress_id: string;
        };
        Returns: Json;
      };
      submit_external_peer_review_backup_v6: {
        Args: {
          p_decision: string;
          p_feedback?: string;
          p_is_continuation?: boolean;
          p_progress_id: string;
        };
        Returns: Json;
      };
      submit_individual_task_v1: {
        Args: { p_progress_id: string; p_submission_data: Json };
        Returns: Json;
      };
      submit_individual_task_v1_backup_v1: {
        Args: { p_progress_id: string; p_submission_data: Json };
        Returns: Json;
      };
      submit_individual_task_v1_backup_v2: {
        Args: { p_progress_id: string; p_submission_data: Json };
        Returns: Json;
      };
      submit_individual_weekly_report_v1: {
        Args: { p_as_draft?: boolean; p_submission_data: Json };
        Returns: Json;
      };
      submit_individual_weekly_report_v1_backup_v1: {
        Args: { p_as_draft?: boolean; p_submission_data: Json };
        Returns: Json;
      };
      submit_peer_review: {
        Args: {
          p_completeness_score?: number;
          p_decision: string;
          p_feedback?: string;
          p_overall_score?: number;
          p_quality_score?: number;
          p_review_data?: Json;
          p_task_id: string;
        };
        Returns: Json;
      };
      submit_peer_review_with_rate_limit: {
        Args: {
          p_decision: string;
          p_feedback?: string;
          p_reviewer_user_id: string;
          p_task_progress_id: string;
        };
        Returns: Json;
      };
      submit_strike_explanation: {
        Args: { p_explanation: string; p_strike_id: string };
        Returns: boolean;
      };
      submit_team_weekly_report_v1: {
        Args: { p_submission_data: Json; p_team_id: string };
        Returns: Json;
      };
      suggest_task_v1: {
        Args: {
          p_achievement_id: string;
          p_description: string;
          p_title: string;
        };
        Returns: Json;
      };
      team_stage_unlocked_v1: {
        Args: { p_achievement_id: string; p_team_id: string };
        Returns: boolean;
      };
      teammate_match_begin_v1: { Args: { p_user_id: string }; Returns: Json };
      teammate_match_fail_v1: {
        Args: { p_error: string; p_user_id: string };
        Returns: undefined;
      };
      teammate_match_finish_v1: {
        Args: {
          p_matches: Json;
          p_meta: Json;
          p_signature: string;
          p_user_id: string;
        };
        Returns: undefined;
      };
      update_meeting_draft: {
        Args: {
          p_call_type?: string;
          p_client_name?: string;
          p_client_type?: string;
          p_how_it_went?: string;
          p_meeting_data?: Json;
          p_meeting_id: string;
          p_new_things_learned?: string;
        };
        Returns: Json;
      };
      update_task_status_deprecated: {
        Args: {
          p_progress_id: string;
          p_status: Database["public"]["Enums"]["task_status_type"];
          p_submission_data?: Json;
          p_submission_notes?: string;
        };
        Returns: {
          message: string;
          success: boolean;
        }[];
      };
      update_task_template: {
        Args: {
          p_base_points_reward?: number;
          p_base_xp_reward?: number;
          p_category?: Database["public"]["Enums"]["task_category_type"];
          p_deliverables?: string[];
          p_description?: string;
          p_detailed_instructions?: string;
          p_difficulty_level?: number;
          p_estimated_hours?: number;
          p_learning_objectives?: string[];
          p_peer_review_criteria?: Json;
          p_priority?: Database["public"]["Enums"]["task_priority_type"];
          p_propagation_mode?: string;
          p_requires_review?: boolean;
          p_resources?: Json;
          p_review_instructions?: string;
          p_tags?: string[];
          p_task_id: string;
          p_tips_content?: Json;
          p_title?: string;
        };
        Returns: Json;
      };
      update_team_member_role_v2: {
        Args: {
          p_new_role: Database["public"]["Enums"]["team_role_type"];
          p_team_id: string;
          p_user_id: string;
        };
        Returns: undefined;
      };
      update_team_strikes_count: {
        Args: { team_id_param: string };
        Returns: undefined;
      };
      update_user_profile: {
        Args: { p_avatar_url?: string; p_name: string };
        Returns: Json;
      };
      user_can_manage_task: {
        Args: { p_action: string; p_progress_id: string; p_user_id: string };
        Returns: {
          can_manage: boolean;
          is_assigned_user: boolean;
          user_role: string;
        }[];
      };
      user_can_see_confidential_tasks: {
        Args: { p_team_id: string; p_user_id: string };
        Returns: boolean;
      };
      weekly_report_email_mark_sent_v1: {
        Args: {
          p_context: string;
          p_email: string;
          p_kind: string;
          p_user_id: string;
          p_week_number: number;
          p_week_year: number;
        };
        Returns: number;
      };
    };
    Enums: {
      peer_review_status_type:
        | "pending_assignment"
        | "assigned"
        | "in_review"
        | "completed"
        | "cancelled";
      primary_role_type: "user" | "admin";
      revenue_type: "recurring" | "one_time";
      scholarship_agreement_language: "lv" | "en";
      scholarship_agreement_status:
        | "draft"
        | "identity_verified"
        | "awaiting_student_signature"
        | "student_signed"
        | "awaiting_school_signature"
        | "school_signed"
        | "archived"
        | "cancelled"
        | "expired"
        | "failed"
        | "dropped_out"
        | "terminated_by_school";
      scholarship_agreement_type:
        "full" | "partial" | "part_time" | "laptop" | "keycard";
      scholarship_event_type:
        | "form_submitted"
        | "identity_started"
        | "identity_verified"
        | "identity_mismatch"
        | "signing_created"
        | "signer_signed"
        | "school_signer_added"
        | "signing_completed"
        | "archived"
        | "email_completed_sent"
        | "cancelled"
        | "expired"
        | "error"
        | "data_minimized"
        | "status_changed";
      status_state: "active" | "archived";
      task_category_type:
        | "onboarding"
        | "development"
        | "design"
        | "marketing"
        | "business"
        | "testing"
        | "deployment"
        | "milestone"
        | "customer-acquisition"
        | "product-foundation"
        | "idea-validation"
        | "repeatable-tasks"
        | "team-growth"
        | "legal-finance"
        | "pitch"
        | "founder-mindset"
        | "reading"
        | "customer-discovery"
        | "building"
        | "business-fundamentals";
      task_context_type: "individual" | "team";
      task_history_action_type:
        | "created"
        | "assigned"
        | "unassigned"
        | "status_changed"
        | "updated"
        | "deleted";
      task_priority_type: "low" | "medium" | "high" | "urgent";
      task_status_type:
        | "not_started"
        | "in_progress"
        | "completed"
        | "cancelled"
        | "pending_review"
        | "approved"
        | "rejected"
        | "revision_required";
      team_role_type: "member" | "leader" | "founder" | "co_founder";
      transaction_type:
        | "task"
        | "revenue"
        | "validation"
        | "team_cost"
        | "achievement"
        | "meeting"
        | "weekly_report_penalty"
        | "weekly_report_refund"
        | "admin_grant";
    };
    CompositeTypes: {
      [_ in never]: never;
    };
  };
};

type DatabaseWithoutInternals = Omit<Database, "__InternalSupabase">;

type DefaultSchema = DatabaseWithoutInternals[Extract<
  keyof Database,
  "public"
>];

export type Tables<
  DefaultSchemaTableNameOrOptions extends
    | keyof (DefaultSchema["Tables"] & DefaultSchema["Views"])
    | { schema: keyof DatabaseWithoutInternals },
  TableName extends (DefaultSchemaTableNameOrOptions extends {
    schema: keyof DatabaseWithoutInternals;
  }
    ? keyof (DatabaseWithoutInternals[DefaultSchemaTableNameOrOptions["schema"]]["Tables"] &
        DatabaseWithoutInternals[DefaultSchemaTableNameOrOptions["schema"]]["Views"])
    : never) = never,
> = DefaultSchemaTableNameOrOptions extends {
  schema: keyof DatabaseWithoutInternals;
}
  ? (DatabaseWithoutInternals[DefaultSchemaTableNameOrOptions["schema"]]["Tables"] &
      DatabaseWithoutInternals[DefaultSchemaTableNameOrOptions["schema"]]["Views"])[TableName] extends {
      Row: infer R;
    }
    ? R
    : never
  : DefaultSchemaTableNameOrOptions extends keyof (DefaultSchema["Tables"] &
        DefaultSchema["Views"])
    ? (DefaultSchema["Tables"] &
        DefaultSchema["Views"])[DefaultSchemaTableNameOrOptions] extends {
        Row: infer R;
      }
      ? R
      : never
    : never;

export type TablesInsert<
  DefaultSchemaTableNameOrOptions extends
    keyof DefaultSchema["Tables"] | { schema: keyof DatabaseWithoutInternals },
  TableName extends (DefaultSchemaTableNameOrOptions extends {
    schema: keyof DatabaseWithoutInternals;
  }
    ? keyof DatabaseWithoutInternals[DefaultSchemaTableNameOrOptions["schema"]]["Tables"]
    : never) = never,
> = DefaultSchemaTableNameOrOptions extends {
  schema: keyof DatabaseWithoutInternals;
}
  ? DatabaseWithoutInternals[DefaultSchemaTableNameOrOptions["schema"]]["Tables"][TableName] extends {
      Insert: infer I;
    }
    ? I
    : never
  : DefaultSchemaTableNameOrOptions extends keyof DefaultSchema["Tables"]
    ? DefaultSchema["Tables"][DefaultSchemaTableNameOrOptions] extends {
        Insert: infer I;
      }
      ? I
      : never
    : never;

export type TablesUpdate<
  DefaultSchemaTableNameOrOptions extends
    keyof DefaultSchema["Tables"] | { schema: keyof DatabaseWithoutInternals },
  TableName extends (DefaultSchemaTableNameOrOptions extends {
    schema: keyof DatabaseWithoutInternals;
  }
    ? keyof DatabaseWithoutInternals[DefaultSchemaTableNameOrOptions["schema"]]["Tables"]
    : never) = never,
> = DefaultSchemaTableNameOrOptions extends {
  schema: keyof DatabaseWithoutInternals;
}
  ? DatabaseWithoutInternals[DefaultSchemaTableNameOrOptions["schema"]]["Tables"][TableName] extends {
      Update: infer U;
    }
    ? U
    : never
  : DefaultSchemaTableNameOrOptions extends keyof DefaultSchema["Tables"]
    ? DefaultSchema["Tables"][DefaultSchemaTableNameOrOptions] extends {
        Update: infer U;
      }
      ? U
      : never
    : never;

export type Enums<
  DefaultSchemaEnumNameOrOptions extends
    keyof DefaultSchema["Enums"] | { schema: keyof DatabaseWithoutInternals },
  EnumName extends (DefaultSchemaEnumNameOrOptions extends {
    schema: keyof DatabaseWithoutInternals;
  }
    ? keyof DatabaseWithoutInternals[DefaultSchemaEnumNameOrOptions["schema"]]["Enums"]
    : never) = never,
> = DefaultSchemaEnumNameOrOptions extends {
  schema: keyof DatabaseWithoutInternals;
}
  ? DatabaseWithoutInternals[DefaultSchemaEnumNameOrOptions["schema"]]["Enums"][EnumName]
  : DefaultSchemaEnumNameOrOptions extends keyof DefaultSchema["Enums"]
    ? DefaultSchema["Enums"][DefaultSchemaEnumNameOrOptions]
    : never;

export type CompositeTypes<
  PublicCompositeTypeNameOrOptions extends
    | keyof DefaultSchema["CompositeTypes"]
    | { schema: keyof DatabaseWithoutInternals },
  CompositeTypeName extends (PublicCompositeTypeNameOrOptions extends {
    schema: keyof DatabaseWithoutInternals;
  }
    ? keyof DatabaseWithoutInternals[PublicCompositeTypeNameOrOptions["schema"]]["CompositeTypes"]
    : never) = never,
> = PublicCompositeTypeNameOrOptions extends {
  schema: keyof DatabaseWithoutInternals;
}
  ? DatabaseWithoutInternals[PublicCompositeTypeNameOrOptions["schema"]]["CompositeTypes"][CompositeTypeName]
  : PublicCompositeTypeNameOrOptions extends keyof DefaultSchema["CompositeTypes"]
    ? DefaultSchema["CompositeTypes"][PublicCompositeTypeNameOrOptions]
    : never;

export const Constants = {
  public: {
    Enums: {
      peer_review_status_type: [
        "pending_assignment",
        "assigned",
        "in_review",
        "completed",
        "cancelled",
      ],
      primary_role_type: ["user", "admin"],
      revenue_type: ["recurring", "one_time"],
      scholarship_agreement_language: ["lv", "en"],
      scholarship_agreement_status: [
        "draft",
        "identity_verified",
        "awaiting_student_signature",
        "student_signed",
        "awaiting_school_signature",
        "school_signed",
        "archived",
        "cancelled",
        "expired",
        "failed",
        "dropped_out",
        "terminated_by_school",
      ],
      scholarship_agreement_type: [
        "full",
        "partial",
        "part_time",
        "laptop",
        "keycard",
      ],
      scholarship_event_type: [
        "form_submitted",
        "identity_started",
        "identity_verified",
        "identity_mismatch",
        "signing_created",
        "signer_signed",
        "school_signer_added",
        "signing_completed",
        "archived",
        "email_completed_sent",
        "cancelled",
        "expired",
        "error",
        "data_minimized",
        "status_changed",
      ],
      status_state: ["active", "archived"],
      task_category_type: [
        "onboarding",
        "development",
        "design",
        "marketing",
        "business",
        "testing",
        "deployment",
        "milestone",
        "customer-acquisition",
        "product-foundation",
        "idea-validation",
        "repeatable-tasks",
        "team-growth",
        "legal-finance",
        "pitch",
        "founder-mindset",
        "reading",
        "customer-discovery",
        "building",
        "business-fundamentals",
      ],
      task_context_type: ["individual", "team"],
      task_history_action_type: [
        "created",
        "assigned",
        "unassigned",
        "status_changed",
        "updated",
        "deleted",
      ],
      task_priority_type: ["low", "medium", "high", "urgent"],
      task_status_type: [
        "not_started",
        "in_progress",
        "completed",
        "cancelled",
        "pending_review",
        "approved",
        "rejected",
        "revision_required",
      ],
      team_role_type: ["member", "leader", "founder", "co_founder"],
      transaction_type: [
        "task",
        "revenue",
        "validation",
        "team_cost",
        "achievement",
        "meeting",
        "weekly_report_penalty",
        "weekly_report_refund",
        "admin_grant",
      ],
    },
  },
} as const;
