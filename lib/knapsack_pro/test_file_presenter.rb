# frozen_string_literal: true

module KnapsackPro
  class TestFilePresenter
    def self.stringify_paths(test_file_paths)
      require "shellwords"
      Shellwords.join(test_file_paths)
    end

    def self.paths(test_files)
      test_files.map { |t| t['path'] }
    end

    def self.test_files(paths)
      paths.map { |path| { 'path' => path } }
    end
  end
end
