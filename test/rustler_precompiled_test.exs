defmodule RustlerPrecompiledTest do
  use ExUnit.Case, async: true

  import ExUnit.CaptureLog

  @available_targets RustlerPrecompiled.Config.default_targets()
  @available_nif_versions RustlerPrecompiled.Config.available_nif_versions()
  @default_nif_versions RustlerPrecompiled.Config.default_nif_versions()

  describe "target/1" do
    test "arm 64 bits in an Apple with Darwin-based OS" do
      target_system = %{arch: "arm", vendor: "apple", os: "darwin20.3.0"}

      config = %{
        target_system: target_system,
        nif_version: "2.16",
        os_type: {:unix, :darwin}
      }

      assert {:ok, "nif-2.16-aarch64-apple-darwin"} =
               RustlerPrecompiled.target(config, @available_targets, @available_nif_versions)
    end

    test "x86_64 in an Apple machine with Darwin-based OS" do
      target_system = %{arch: "x86_64", vendor: "apple", os: "darwin20.3.0"}

      config = %{
        target_system: target_system,
        nif_version: "2.15",
        os_type: {:unix, :darwin}
      }

      assert {:ok, "nif-2.15-x86_64-apple-darwin"} =
               RustlerPrecompiled.target(config, @available_targets, @available_nif_versions)
    end

    test "x86_64 in a PC running RedHat Linux" do
      target_system = %{arch: "x86_64", vendor: "redhat", os: "linux", abi: "gnu"}

      config = %{
        target_system: target_system,
        nif_version: "2.14",
        os_type: {:unix, :linux}
      }

      assert {:ok, "nif-2.14-x86_64-unknown-linux-gnu"} =
               RustlerPrecompiled.target(config, @available_targets, @available_nif_versions)
    end

    test "x86_64 in a PC running SUSE Linux" do
      target_system = %{arch: "x86_64", vendor: "suse", os: "linux", abi: "gnu"}

      config = %{
        target_system: target_system,
        nif_version: "2.14",
        os_type: {:unix, :linux}
      }

      assert {:ok, "nif-2.14-x86_64-unknown-linux-gnu"} =
               RustlerPrecompiled.target(config, @available_targets, @available_nif_versions)
    end

    test "x86_64 in a PC running Alpine Linux" do
      target_system = %{arch: "x86_64", vendor: "alpine", os: "linux", abi: "musl"}

      config = %{
        target_system: target_system,
        nif_version: "2.14",
        os_type: {:unix, :linux}
      }

      assert {:ok, "nif-2.14-x86_64-unknown-linux-musl"} =
               RustlerPrecompiled.target(config, @available_targets, @available_nif_versions)
    end

    test "x86_64 in a conda Linux environment" do
      target_system = %{arch: "x86_64", vendor: "conda", os: "linux", abi: "gnu"}

      config = %{
        target_system: target_system,
        nif_version: "2.14",
        os_type: {:unix, :linux}
      }

      assert {:ok, "nif-2.14-x86_64-unknown-linux-gnu"} =
               RustlerPrecompiled.target(config, @available_targets, @available_nif_versions)
    end

    test "x86_64 or amd64 in a PC running Linux" do
      target_system = %{arch: "amd64", vendor: "pc", os: "linux", abi: "gnu"}

      config = %{
        target_system: target_system,
        nif_version: "2.14",
        os_type: {:unix, :linux}
      }

      assert {:ok, "nif-2.14-x86_64-unknown-linux-gnu"} =
               RustlerPrecompiled.target(config, @available_targets, @available_nif_versions)

      config = %{
        config
        | target_system: %{arch: "x86_64", vendor: "unknown", os: "linux", abi: "gnu"}
      }

      assert {:ok, "nif-2.14-x86_64-unknown-linux-gnu"} =
               RustlerPrecompiled.target(config, @available_targets, @available_nif_versions)
    end

    test "arm running a Linux OS" do
      config = %{
        target_system: %{arch: "arm", vendor: "unknown", os: "linux", abi: "gnueabihf"},
        nif_version: "2.16",
        os_type: {:unix, :linux}
      }

      assert {:ok, "nif-2.16-arm-unknown-linux-gnueabihf"} =
               RustlerPrecompiled.target(config, @available_targets, @available_nif_versions)
    end

    test "arm64 running a Linux OS" do
      config = %{
        target_system: %{arch: "aarch64", vendor: "unknown", os: "linux", abi: "gnu"},
        nif_version: "2.16",
        os_type: {:unix, :linux}
      }

      assert {:ok, "nif-2.16-aarch64-unknown-linux-gnu"} =
               RustlerPrecompiled.target(config, @available_targets, @available_nif_versions)
    end

    test "arm64 running in a Darwin-based OS targeting Linux" do
      config = %{
        target_system: %{arch: "aarch64", vendor: "unknown", os: "linux", abi: "gnu"},
        nif_version: "2.16",
        os_type: {:unix, :darwin}
      }

      assert {:ok, "nif-2.16-aarch64-unknown-linux-gnu"} =
               RustlerPrecompiled.target(config, @available_targets, @available_nif_versions)
    end

    test "x86_64 running on Windows with MSVC ABI" do
      config = %{
        target_system: %{},
        word_size: 8,
        nif_version: "2.14",
        os_type: {:win32, :nt}
      }

      assert {:ok, "nif-2.14-x86_64-pc-windows-msvc"} =
               RustlerPrecompiled.target(config, @available_targets, @available_nif_versions)
    end

    test "arm running on windows targeting Linux" do
      config = %{
        target_system: %{arch: "arm", vendor: "unknown", os: "linux", abi: "gnueabihf"},
        word_size: 8,
        nif_version: "2.14",
        os_type: {:win32, :nt}
      }

      assert {:ok, "nif-2.14-arm-unknown-linux-gnueabihf"} =
               RustlerPrecompiled.target(config, @available_targets, @available_nif_versions)
    end

    test "riscv64 running a Linux OS" do
      config = %{
        target_system: %{arch: "riscv64", vendor: "unknown", os: "linux", abi: "gnu"},
        nif_version: "2.16",
        os_type: {:unix, :linux}
      }

      assert {:ok, "nif-2.16-riscv64gc-unknown-linux-gnu"} =
               RustlerPrecompiled.target(
                 config,
                 @available_targets ++ ["riscv64gc-unknown-linux-gnu"],
                 @available_nif_versions
               )
    end

    test "riscv64 running a Linux OS with MUSL" do
      config = %{
        target_system: %{arch: "riscv64", vendor: "unknown", os: "linux", abi: "musl"},
        nif_version: "2.16",
        os_type: {:unix, :linux}
      }

      assert {:ok, "nif-2.16-riscv64gc-unknown-linux-musl"} =
               RustlerPrecompiled.target(
                 config,
                 @available_targets ++ ["riscv64gc-unknown-linux-musl"],
                 @available_nif_versions
               )
    end

    test "amd64 running FreeBSD" do
      target_system = %{arch: "amd64", vendor: "portbld", os: "freebsd13.1"}

      config = %{
        target_system: target_system,
        nif_version: "2.16",
        os_type: {:unix, :freebsd}
      }

      assert {:ok, "nif-2.16-x86_64-unknown-freebsd"} =
               RustlerPrecompiled.target(
                 config,
                 RustlerPrecompiled.Config.available_targets(),
                 @available_nif_versions
               )
    end

    test "without specified available_targets or available_nif_versions" do
      config = %{
        target_system: %{arch: "arm", vendor: "unknown", os: "linux", abi: "gnueabihf"},
        nif_version: "2.16",
        os_type: {:unix, :linux}
      }

      assert {:ok, "nif-2.16-arm-unknown-linux-gnueabihf"} = RustlerPrecompiled.target(config)
    end

    test "target not available" do
      config = %{
        target_system: %{arch: "i686", vendor: "unknown", os: "linux", abi: "gnu"},
        nif_version: "2.14",
        os_type: {:unix, :linux}
      }

      error_message =
        """
        precompiled NIF is not available for this target: \"i686-unknown-linux-gnu\".
        The available targets are:
         - aarch64-apple-darwin
         - aarch64-unknown-linux-gnu
         - aarch64-unknown-linux-musl
         - arm-unknown-linux-gnueabihf
         - riscv64gc-unknown-linux-gnu
         - x86_64-apple-darwin
         - x86_64-pc-windows-gnu
         - x86_64-pc-windows-msvc
         - x86_64-unknown-linux-gnu
         - x86_64-unknown-linux-musl
        """
        |> String.replace("\r\n", "\n")
        |> String.trim()

      assert {:error, ^error_message} = RustlerPrecompiled.target(config, @available_targets)
    end

    test "nif_version not available" do
      config = %{
        target_system: %{arch: "arm", vendor: "unknown", os: "linux", abi: "gnueabihf"},
        nif_version: "2.10",
        os_type: {:unix, :linux}
      }

      error_message =
        "precompiled NIF is not available for this NIF version: \"2.10\".\nThe available NIF versions are:\n - 2.14\n - 2.15\n - 2.16\n - 2.17\n - 2.18"

      assert {:error, ^error_message} =
               RustlerPrecompiled.target(config, @available_targets, @available_nif_versions)
    end
  end

  test "find_compatible_nif_version/2" do
    available = ~w(2.14 2.15 2.16)

    assert RustlerPrecompiled.find_compatible_nif_version("2.14", available) == {:ok, "2.14"}
    assert RustlerPrecompiled.find_compatible_nif_version("2.15", available) == {:ok, "2.15"}
    assert RustlerPrecompiled.find_compatible_nif_version("2.16", available) == {:ok, "2.16"}
    assert RustlerPrecompiled.find_compatible_nif_version("2.17", available) == {:ok, "2.16"}
    assert RustlerPrecompiled.find_compatible_nif_version("2.13", available) == :error
    assert RustlerPrecompiled.find_compatible_nif_version("3.0", available) == :error
    assert RustlerPrecompiled.find_compatible_nif_version("1.0", available) == :error

    assert RustlerPrecompiled.find_compatible_nif_version("2.14", ["2.14"]) == {:ok, "2.14"}
    assert RustlerPrecompiled.find_compatible_nif_version("2.17", ["2.14"]) == {:ok, "2.14"}
    assert RustlerPrecompiled.find_compatible_nif_version("2.13", ["2.14"]) == :error
  end

  describe "maybe_override_with_env_vars/2" do
    test "apple host without target env vars" do
      host_system = %{
        arch: "x86_64",
        vendor: "apple",
        os: "darwin20.3.0"
      }

      assert RustlerPrecompiled.maybe_override_with_env_vars(host_system, fn _ -> nil end) ==
               host_system
    end

    test "apple host and linux target" do
      host_system = %{
        arch: "x86_64",
        vendor: "apple",
        os: "darwin20.3.0"
      }

      env_with_targets = fn
        "TARGET_OS" -> "linux"
        "TARGET_ARCH" -> "aarch64"
        "TARGET_ABI" -> "gnu"
        _ -> nil
      end

      assert RustlerPrecompiled.maybe_override_with_env_vars(host_system, env_with_targets) == %{
               arch: "aarch64",
               vendor: "unknown",
               os: "linux",
               abi: "gnu"
             }
    end

    test "apple host and freebsd target with vendor" do
      host_system = %{
        arch: "x86_64",
        vendor: "apple",
        os: "darwin20.3.0"
      }

      env_with_targets = fn
        "TARGET_OS" -> "freebsd"
        "TARGET_ARCH" -> "arm"
        "TARGET_ABI" -> "musl"
        "TARGET_VENDOR" -> "ecorp"
      end

      assert RustlerPrecompiled.maybe_override_with_env_vars(host_system, env_with_targets) == %{
               arch: "arm",
               vendor: "ecorp",
               os: "freebsd",
               abi: "musl"
             }
    end

    test "apple host and linux target without vendor" do
      host_system = %{
        arch: "x86_64",
        vendor: "apple",
        os: "darwin20.3.0"
      }

      env_with_targets = fn
        "TARGET_OS" -> "linux"
        "TARGET_ARCH" -> "arm"
        "TARGET_ABI" -> "musl"
        _ -> nil
      end

      assert RustlerPrecompiled.maybe_override_with_env_vars(host_system, env_with_targets) == %{
               arch: "arm",
               vendor: "unknown",
               os: "linux",
               abi: "musl"
             }
    end

    test "windows host and windows target with the same vendor" do
      host_system = %{
        arch: "x86_64",
        vendor: "pc",
        os: "windows"
      }

      env_with_targets = fn
        "TARGET_OS" -> "windows"
        "TARGET_ARCH" -> "x86_64"
        "TARGET_ABI" -> "msvc"
        "TARGET_VENDOR" -> "pc"
      end

      assert RustlerPrecompiled.maybe_override_with_env_vars(host_system, env_with_targets) == %{
               arch: "x86_64",
               vendor: "pc",
               os: "windows",
               abi: "msvc"
             }
    end
  end

  @tag :tmp_dir
  test "check_integrity_from_map/3", %{tmp_dir: tmp_dir} do
    content = "Roses are red\nViolets are blue\n"

    file_path = Path.join(tmp_dir, "poem.txt")
    :ok = File.write(file_path, content)

    # the checksum is calculated with `:crypto.hash(:sha256, content) |> Base.encode16(case: :lower)`
    checksum_map = %{
      "poem.txt" => "sha256:fe16da553f29a704ad4c78624bc9354b8e4df6e4de8edb5b0f8d9f9090501911"
    }

    assert :ok = RustlerPrecompiled.check_integrity_from_map(checksum_map, file_path, MyModule)

    assert {:error,
            "the precompiled NIF file does not exist in the checksum file. Please consider run: `mix rustler_precompiled.download MyModule --only-local` to generate the checksum file."} =
             RustlerPrecompiled.check_integrity_from_map(checksum_map, "idontexist", MyModule)

    not_supported_checksum_map = %{
      "poem.txt" => "md5:fe16da553f29a704ad4c78624bc9354b8e4df6e4de8edb5b0f8d9f9090501911"
    }

    assert {:error,
            "checksum algorithm is not supported: :md5. The supported ones are:\n - sha256"} =
             RustlerPrecompiled.check_integrity_from_map(
               not_supported_checksum_map,
               file_path,
               MyModule
             )

    :ok = File.write(file_path, "let's change the content of the file")

    assert {:error, "the integrity check failed because the checksum of files does not match"} =
             RustlerPrecompiled.check_integrity_from_map(checksum_map, file_path, MyModule)

    wrong_file_path = Path.join(tmp_dir, "i-dont-exist/poem.txt")

    assert {:error, message} =
             RustlerPrecompiled.check_integrity_from_map(checksum_map, wrong_file_path, MyModule)

    assert message =~ "cannot read the file for checksum comparison: "
    assert message =~ wrong_file_path
    assert message =~ "Reason: :enoent"
  end

  describe "download_or_reuse_nif_file/2" do
    setup do
      root_path = File.cwd!()
      nif_fixtures_dir = Path.join(root_path, "test/fixtures")
      checksum_sample_file = Path.join(nif_fixtures_dir, "checksum-sample-file.exs")
      checksum_sample = File.read!(checksum_sample_file)

      {:ok, nif_fixtures_dir: nif_fixtures_dir, checksum_sample: checksum_sample}
    end

    @tag :tmp_dir
    test "a project using precompiled NIFs from cache", %{
      tmp_dir: tmp_dir,
      checksum_sample: checksum_sample,
      nif_fixtures_dir: nif_fixtures_dir
    } do
      in_tmp(tmp_dir, fn ->
        File.write!("checksum-Elixir.RustlerPrecompilationExample.Native.exs", checksum_sample)

        result =
          capture_log(fn ->
            config =
              RustlerPrecompiled.Config.new(
                otp_app: :rustler_precompiled,
                module: RustlerPrecompilationExample.Native,
                base_cache_dir: nif_fixtures_dir,
                base_url:
                  "https://github.com/philss/rustler_precompilation_example/releases/download/v0.2.0",
                version: "0.2.0",
                crate: "example",
                targets: @available_targets,
                nif_versions: @default_nif_versions,
                force_build: false
              )

            {:ok, metadata} = RustlerPrecompiled.build_metadata(config)

            assert {:ok, result} = RustlerPrecompiled.download_or_reuse_nif_file(config, metadata)

            assert result.load?
            assert {:rustler_precompiled, path} = result.load_from

            assert path =~ "priv/native"
            assert path =~ "example-v0.2.0-nif"
          end)

        refute result =~ "Downloading"
        refute result =~ "http://localhost"
        assert result =~ "from cache"
      end)
    end

    @tag :tmp_dir
    test "a project downloading precompiled NIFs through a redirect with large headers", %{
      tmp_dir: tmp_dir,
      checksum_sample: checksum_sample,
      nif_fixtures_dir: nif_fixtures_dir
    } do
      passby = Passby.open()
      me = self()

      in_tmp(tmp_dir, fn ->
        File.write!("checksum-Elixir.RustlerPrecompilationExample.Native.exs", checksum_sample)

        Passby.expect_once(passby, "GET", "/download/:file_name", fn conn ->
          file_name = List.last(conn.path_info)

          conn
          |> Passby.put_resp_header("content-security-policy", String.duplicate("a", 12 * 1024))
          |> Passby.put_resp_header("location", "#{passby.url}/artifacts/#{file_name}")
          |> Passby.resp(302, "")
        end)

        Passby.expect_once(passby, "GET", "/artifacts/:file_name", fn conn ->
          file_name = List.last(conn.path_info)

          assert String.ends_with?(file_name, "tar.gz")
          file = File.read!(Path.join([nif_fixtures_dir, "precompiled_nifs", file_name]))

          send(me, {:req, file_name})

          Passby.resp(conn, 200, file)
        end)

        result =
          capture_log(fn ->
            config =
              RustlerPrecompiled.Config.new(
                otp_app: :rustler_precompiled,
                module: RustlerPrecompilationExample.Native,
                base_cache_dir: tmp_dir,
                base_url: "http://localhost:#{passby.port}/download",
                max_retries: 0,
                version: "0.2.0",
                crate: "example",
                targets: @available_targets,
                nif_versions: @default_nif_versions,
                force_build: false
              )

            {:ok, metadata} = RustlerPrecompiled.build_metadata(config)

            assert {:ok, result} = RustlerPrecompiled.download_or_reuse_nif_file(config, metadata)

            assert result.load?
            assert {:rustler_precompiled, path} = result.load_from

            assert path =~ "priv/native"
            assert path =~ "example-v0.2.0-nif"
          end)

        assert result =~ "Downloading"
        assert result =~ "http://localhost:#{passby.port}/download"
        assert result =~ "NIF cached at"
      end)

      assert_received {:req, file_name}
      assert String.ends_with?(file_name, "tar.gz")
    end

    @tag skip:
           Application.spec(:inets, :vsn)
           |> to_string()
           |> String.split(".")
           |> Enum.map(&String.to_integer/1)
           |> then(&(&1 < [9, 7, 2]))
    test "rejects response headers exceeding 64 KiB" do
      passby = Passby.open()

      Passby.expect_once(passby, "GET", "/oversized", fn conn ->
        conn
        |> Passby.put_resp_header("content-security-policy", String.duplicate("a", 64 * 1024))
        |> Passby.resp(200, "unused")
      end)

      capture_log(fn ->
        assert_raise RuntimeError, ~r/header_too_long.*65536/, fn ->
          RustlerPrecompiled.download_nif_artifacts_with_checksums!(
            [{"oversized-headers.tar.gz", "#{passby.url}/oversized"}],
            max_retries: 0
          )
        end
      end)
    end

    @tag :tmp_dir
    test "safely replaces an open NIF file", %{
      tmp_dir: tmp_dir,
      checksum_sample: checksum_sample,
      nif_fixtures_dir: nif_fixtures_dir
    } do
      passby = Passby.open()

      in_tmp(tmp_dir, fn ->
        File.write!("checksum-Elixir.RustlerPrecompilationExample.Native.exs", checksum_sample)

        Passby.expect_once(passby, fn conn ->
          file_name = List.last(conn.path_info)
          file = File.read!(Path.join([nif_fixtures_dir, "precompiled_nifs", file_name]))

          Passby.resp(conn, 200, file)
        end)

        capture_log(fn ->
          config =
            RustlerPrecompiled.Config.new(
              otp_app: :rustler_precompiled,
              module: RustlerPrecompilationExample.Native,
              base_cache_dir: tmp_dir,
              base_url: "http://localhost:#{passby.port}/download",
              version: "0.2.0",
              crate: "example",
              targets: @available_targets,
              nif_versions: @default_nif_versions,
              force_build: false
            )

          {:ok, metadata} = RustlerPrecompiled.build_metadata(config)
          archive = Path.join([nif_fixtures_dir, "precompiled_nifs", metadata.file_name])
          File.mkdir_p!(Path.dirname(metadata.cached_tar_gz))
          File.cp!(archive, metadata.cached_tar_gz)

          lib_file =
            :rustler_precompiled
            |> Application.app_dir("priv/native")
            |> Path.join(Path.rootname(metadata.file_name, ".tar.gz"))

          File.mkdir_p!(Path.dirname(lib_file))
          File.write!(lib_file, "old NIF")

          File.open!(lib_file, [:read, :binary], fn file ->
            assert {:ok, _} = RustlerPrecompiled.download_or_reuse_nif_file(config, metadata)
            assert IO.binread(file, :eof) == "old NIF"
            refute File.read!(lib_file) == "old NIF"
          end)

          File.rm!(metadata.cached_tar_gz)
          File.write!(lib_file, "old NIF")

          File.open!(lib_file, [:read, :binary], fn file ->
            assert {:ok, _} = RustlerPrecompiled.download_or_reuse_nif_file(config, metadata)
            assert IO.binread(file, :eof) == "old NIF"
            refute File.read!(lib_file) == "old NIF"
          end)
        end)
      end)
    end

    @tag :tmp_dir
    test "a project downloading precompiled NIFs with custom header", %{
      tmp_dir: tmp_dir,
      checksum_sample: checksum_sample,
      nif_fixtures_dir: nif_fixtures_dir
    } do
      passby = Passby.open()

      in_tmp(tmp_dir, fn ->
        File.write!("checksum-Elixir.RustlerPrecompilationExample.Native.exs", checksum_sample)

        Passby.expect_once(passby, fn conn ->
          file_name = List.last(conn.path_info)
          file = File.read!(Path.join([nif_fixtures_dir, "precompiled_nifs", file_name]))

          if Passby.get_req_header(conn, "authorization") == ["Token 123"] do
            Passby.resp(conn, 200, file)
          else
            Passby.resp(conn, 401, "Unauthorized")
          end
        end)

        result =
          capture_log(fn ->
            config =
              RustlerPrecompiled.Config.new(
                otp_app: :rustler_precompiled,
                module: RustlerPrecompilationExample.Native,
                base_cache_dir: tmp_dir,
                base_url:
                  {"http://localhost:#{passby.port}/download", [{"authorization", "Token 123"}]},
                version: "0.2.0",
                crate: "example",
                targets: @available_targets,
                nif_versions: @default_nif_versions,
                force_build: false
              )

            {:ok, metadata} = RustlerPrecompiled.build_metadata(config)

            assert {:ok, result} = RustlerPrecompiled.download_or_reuse_nif_file(config, metadata)

            assert result.load?
            assert {:rustler_precompiled, path} = result.load_from

            assert path =~ "priv/native"
            assert path =~ "example-v0.2.0-nif"
          end)

        assert result =~ "Downloading"
        assert result =~ "http://localhost:#{passby.port}/download"
        assert result =~ "NIF cached at"
      end)
    end

    @tag :tmp_dir
    test "a project downloading precompiled NIFs with custom handler", %{
      tmp_dir: tmp_dir,
      checksum_sample: checksum_sample,
      nif_fixtures_dir: nif_fixtures_dir
    } do
      passby = Passby.open(port: 1234)

      in_tmp(tmp_dir, fn ->
        File.write!("checksum-Elixir.RustlerPrecompilationExample.Native.exs", checksum_sample)

        Passby.expect_once(passby, fn conn ->
          %{"file_name" => file_name} = URI.decode_query(conn.query_string)
          file = File.read!(Path.join([nif_fixtures_dir, "precompiled_nifs", file_name]))

          if Passby.get_req_header(conn, "authorization") == ["Token 123"] do
            Passby.resp(conn, 200, file)
          else
            Passby.resp(conn, 401, "Unauthorized")
          end
        end)

        result =
          capture_log(fn ->
            config =
              RustlerPrecompiled.Config.new(
                otp_app: :rustler_precompiled,
                module: RustlerPrecompilationExample.Native,
                base_cache_dir: tmp_dir,
                base_url: {__MODULE__, :url_with_headers},
                version: "0.2.0",
                crate: "example",
                targets: @available_targets,
                nif_versions: @default_nif_versions,
                force_build: false
              )

            {:ok, metadata} = RustlerPrecompiled.build_metadata(config)

            assert {:ok, result} = RustlerPrecompiled.download_or_reuse_nif_file(config, metadata)

            assert result.load?
            assert {:rustler_precompiled, path} = result.load_from

            assert path =~ "priv/native"
            assert path =~ "example-v0.2.0-nif"
          end)

        assert result =~ "Downloading"
        assert result =~ "http://localhost:#{passby.port}/download"
        assert result =~ "NIF cached at"
      end)
    end

    @tag :tmp_dir
    test "a project downloading precompiled NIFs with retry", %{
      tmp_dir: tmp_dir,
      checksum_sample: checksum_sample,
      nif_fixtures_dir: nif_fixtures_dir
    } do
      passby = Passby.open()
      {:ok, agent} = Agent.start_link(fn -> 1 end)

      in_tmp(tmp_dir, fn ->
        File.write!("checksum-Elixir.RustlerPrecompilationExample.Native.exs", checksum_sample)

        Passby.expect(passby, fn conn ->
          current_attempt = Agent.get(agent, & &1)

          if current_attempt == 2 do
            file_name = List.last(conn.path_info)
            file = File.read!(Path.join([nif_fixtures_dir, "precompiled_nifs", file_name]))

            Passby.resp(conn, 200, file)
          else
            :ok = Agent.update(agent, &(&1 + 1))

            Passby.resp(conn, 500, "Server is down")
          end
        end)

        result =
          capture_log(fn ->
            config =
              RustlerPrecompiled.Config.new(
                otp_app: :rustler_precompiled,
                module: RustlerPrecompilationExample.Native,
                base_cache_dir: tmp_dir,
                base_url: "http://localhost:#{passby.port}/download",
                version: "0.2.0",
                crate: "example",
                targets: @available_targets,
                nif_versions: @default_nif_versions,
                force_build: false
              )

            {:ok, metadata} = RustlerPrecompiled.build_metadata(config)

            assert {:ok, result} = RustlerPrecompiled.download_or_reuse_nif_file(config, metadata)

            assert result.load?
            assert {:rustler_precompiled, path} = result.load_from

            assert path =~ "priv/native"
            assert path =~ "example-v0.2.0-nif"
          end)

        assert Agent.get(agent, & &1) == 2

        assert result =~ "Attempt 1 failed"
        assert result =~ "Internal Server Error"

        assert result =~ "Downloading"
        assert result =~ "http://localhost:#{passby.port}/download"
        assert result =~ "NIF cached at"
      end)
    end

    @tag :tmp_dir
    test "a project downloading precompiled NIFs with error and retry disabled", %{
      tmp_dir: tmp_dir,
      checksum_sample: checksum_sample
    } do
      passby = Passby.open()
      {:ok, agent} = Agent.start_link(fn -> [] end)

      in_tmp(tmp_dir, fn ->
        File.write!("checksum-Elixir.RustlerPrecompilationExample.Native.exs", checksum_sample)

        Passby.expect(passby, fn conn ->
          :ok = Agent.update(agent, &[List.last(conn.path_info) | &1])

          Passby.resp(conn, 500, "Server is down")
        end)

        capture_log(fn ->
          config =
            RustlerPrecompiled.Config.new(
              otp_app: :rustler_precompiled,
              module: RustlerPrecompilationExample.Native,
              base_cache_dir: tmp_dir,
              base_url: "http://localhost:#{passby.port}/download",
              version: "0.2.0",
              crate: "ex_windows_api",
              max_retries: 0,
              targets: @available_targets,
              nif_versions: @default_nif_versions,
              force_build: false
            )

          {:ok, metadata} = RustlerPrecompiled.build_metadata(config)

          assert {:error, error} = RustlerPrecompiled.download_or_reuse_nif_file(config, metadata)

          assert error =~ "Server is down"
          assert Agent.get(agent, & &1) == [metadata.file_name]
        end)
      end)
    end

    @tag :tmp_dir
    test "a project downloading precompiled NIFs without the checksum file", %{
      tmp_dir: tmp_dir,
      nif_fixtures_dir: nif_fixtures_dir
    } do
      passby = Passby.open()

      in_tmp(tmp_dir, fn ->
        Passby.expect_once(passby, fn conn ->
          file_name = List.last(conn.path_info)
          file = File.read!(Path.join([nif_fixtures_dir, "precompiled_nifs", file_name]))

          Passby.resp(conn, 200, file)
        end)

        capture_log(fn ->
          config =
            RustlerPrecompiled.Config.new(
              otp_app: :rustler_precompiled,
              module: RustlerPrecompilationExample.Native,
              base_cache_dir: tmp_dir,
              base_url: "http://localhost:#{passby.port}/download",
              version: "0.2.0",
              crate: "example",
              targets: @available_targets,
              nif_versions: @default_nif_versions,
              force_build: false
            )

          {:ok, metadata} = RustlerPrecompiled.build_metadata(config)

          assert {:error, error} = RustlerPrecompiled.download_or_reuse_nif_file(config, metadata)

          assert error =~
                   "the precompiled NIF file does not exist in the checksum file. " <>
                     "Please consider run: `mix rustler_precompiled.download RustlerPrecompilationExample.Native --only-local` " <>
                     "to generate the checksum file."
        end)
      end)
    end
  end

  @tag :tmp_dir
  test "use RustlerPrecompiled calls `load_data_fun` every time the module is loaded", %{
    tmp_dir: tmp_dir
  } do
    nif_fixtures_dir = Path.join(File.cwd!(), "test/fixtures")
    checksum_sample = File.read!(Path.join(nif_fixtures_dir, "checksum-sample-file.exs"))
    Process.register(self(), :load_data_fun_test)

    # Unload the NIF before other tests replace the shared library.
    on_exit(fn ->
      :code.delete(RustlerPrecompilationExample.Native)
      :code.purge(RustlerPrecompilationExample.Native)
    end)

    in_tmp(tmp_dir, fn ->
      File.write!("checksum-Elixir.RustlerPrecompilationExample.Native.exs", checksum_sample)

      {[{module, binary}], _log} =
        with_log(fn ->
          Code.compile_quoted(
            quote do
              defmodule RustlerPrecompilationExample.Native do
                use RustlerPrecompiled,
                  otp_app: :rustler_precompiled,
                  crate: "example",
                  base_url:
                    "https://github.com/philss/rustler_precompilation_example/releases/download/v0.2.0",
                  base_cache_dir: unquote(nif_fixtures_dir),
                  version: "0.2.0",
                  force_build: false,
                  load_data_fun: {RustlerPrecompiledTest.LoadData, :load_data}

                def add(_a, _b), do: :erlang.nif_error(:nif_not_loaded)
              end
            end
          )
        end)

      assert_receive :load_data_called
      assert module.add(1, 2) == 3

      # Loading the same binary again calls it again,
      # so the data is not fixed at compile time.
      :code.delete(module)
      :code.purge(module)
      assert {:module, ^module} = :code.load_binary(module, ~c"nofile", binary)
      assert_receive :load_data_called
    end)
  end

  describe "build_metadata/1" do
    test "builds a valid metadata" do
      config =
        RustlerPrecompiled.Config.new(
          otp_app: :rustler_precompiled,
          module: RustlerPrecompilationExample.Native,
          base_url:
            "https://github.com/philss/rustler_precompilation_example/releases/download/v0.2.0",
          version: "0.2.0",
          crate: "example",
          targets: @available_targets,
          variants: %{},
          nif_versions: @available_nif_versions,
          force_build: false
        )

      assert {:ok, metadata} = RustlerPrecompiled.build_metadata(config)

      assert metadata.otp_app == :rustler_precompiled
      assert metadata.basename == "example"
      assert metadata.crate == "example"

      assert String.ends_with?(metadata.cached_tar_gz, "tar.gz")
      assert [_ | _] = metadata.targets
      assert metadata.nif_versions == @available_nif_versions
      assert metadata.version == "0.2.0"
      assert metadata.base_url == config.base_url
      assert metadata.variants == %{}
    end

    test "returns error when current target is not available" do
      config =
        RustlerPrecompiled.Config.new(
          otp_app: :rustler_precompiled,
          module: RustlerPrecompilationExample.Native,
          base_url:
            "https://github.com/philss/rustler_precompilation_example/releases/download/v0.2.0",
          version: "0.2.0",
          crate: "example",
          targets: ["hexagon-unknown-linux-musl"],
          nif_versions: @available_nif_versions,
          force_build: false
        )

      assert {:error, error} = RustlerPrecompiled.build_metadata(config)
      assert error =~ "precompiled NIF is not available for this target: "
      assert error =~ ".\nThe available targets are:\n - hexagon-unknown-linux-musl"
    end

    test "returns a base metadata when target is not available but force build is enabled" do
      config = %RustlerPrecompiled.Config{
        otp_app: :rustler_precompiled,
        module: RustlerPrecompilationExample.Native,
        base_url:
          "https://github.com/philss/rustler_precompilation_example/releases/download/v0.2.0",
        version: "0.2.0",
        crate: "example",
        targets: ["hexagon-unknown-linux-musl"],
        nif_versions: @available_nif_versions,
        force_build?: true
      }

      assert {:ok, base_metadata} = RustlerPrecompiled.build_metadata(config)

      assert base_metadata[:otp_app] == :rustler_precompiled
      assert base_metadata[:crate] == "example"
      assert base_metadata[:targets] == ["hexagon-unknown-linux-musl"]
      assert base_metadata[:nif_versions] == @available_nif_versions
      assert base_metadata[:version] == "0.2.0"
      assert base_metadata[:base_url] == config.base_url
    end

    test "returns error when current nif_version is not available" do
      config = %RustlerPrecompiled.Config{
        otp_app: :rustler_precompiled,
        module: RustlerPrecompilationExample.Native,
        base_url:
          "https://github.com/philss/rustler_precompilation_example/releases/download/v0.2.0",
        version: "0.2.0",
        crate: "example",
        targets: @available_targets,
        nif_versions: ["4.2"]
      }

      assert {:error, error} = RustlerPrecompiled.build_metadata(config)
      assert error =~ "precompiled NIF is not available for this NIF version: "
      assert error =~ ".\nThe available NIF versions are:\n - 4.2"
    end

    test "returns a base metadata when nif_version is not available but force build is enabled" do
      config = %RustlerPrecompiled.Config{
        otp_app: :rustler_precompiled,
        module: RustlerPrecompilationExample.Native,
        base_url:
          "https://github.com/philss/rustler_precompilation_example/releases/download/v0.2.0",
        version: "0.2.0",
        crate: "example",
        targets: @available_targets,
        nif_versions: ["4.2"],
        force_build?: true
      }

      assert {:ok, base_metadata} = RustlerPrecompiled.build_metadata(config)

      assert base_metadata[:otp_app] == :rustler_precompiled
      assert base_metadata[:crate] == "example"
      assert base_metadata[:targets] == @available_targets
      assert base_metadata[:nif_versions] == ["4.2"]
      assert base_metadata[:version] == "0.2.0"
      assert base_metadata[:base_url] == config.base_url
    end

    test "builds a valid metadata with a restrict NIF versions list" do
      config =
        RustlerPrecompiled.Config.new(
          otp_app: :rustler_precompiled,
          module: RustlerPrecompilationExample.Native,
          base_url:
            "https://github.com/philss/rustler_precompilation_example/releases/download/v0.2.0",
          version: "0.2.0",
          crate: "example",
          targets: @available_targets,
          nif_versions: ["2.15"],
          force_build: false
        )

      assert {:ok, metadata} = RustlerPrecompiled.build_metadata(config)

      assert metadata.nif_versions == ["2.15"]
    end

    test "builds a valid metadata with specified variants" do
      config =
        RustlerPrecompiled.Config.new(
          otp_app: :rustler_precompiled,
          module: RustlerPrecompilationExample.Native,
          base_url:
            "https://github.com/philss/rustler_precompilation_example/releases/download/v0.2.0",
          version: "0.2.0",
          crate: "example",
          targets: @available_targets,
          variants: %{
            "x86_64-unknown-linux-gnu" => [
              old_glibc: fn _config -> true end,
              legacy_cpus: fn _config -> true end
            ]
          },
          nif_versions: @available_nif_versions,
          force_build: false
        )

      assert {:ok, metadata} = RustlerPrecompiled.build_metadata(config)

      assert metadata.variants == %{"x86_64-unknown-linux-gnu" => [:old_glibc, :legacy_cpus]}

      # We need this guard because not every one is running the tests in the same OS/Arch.
      if metadata.lib_name =~ "x86_64-unknown-linux-gnu" do
        assert String.ends_with?(metadata.lib_name, "--old_glibc")
        assert String.ends_with?(metadata.file_name, "--old_glibc.so.tar.gz")
      end
    end

    test "builds a valid metadata saving the current variant as legacy CPU" do
      config =
        RustlerPrecompiled.Config.new(
          otp_app: :rustler_precompiled,
          module: RustlerPrecompilationExample.Native,
          base_url:
            "https://github.com/philss/rustler_precompilation_example/releases/download/v0.2.0",
          version: "0.2.0",
          crate: "example",
          targets: @available_targets,
          variants: %{
            "x86_64-unknown-linux-gnu" => [
              old_glibc: fn _config -> false end,
              legacy_cpus: fn _config -> true end
            ]
          },
          nif_versions: @available_nif_versions,
          force_build: false
        )

      assert {:ok, metadata} = RustlerPrecompiled.build_metadata(config)

      assert metadata.variants == %{"x86_64-unknown-linux-gnu" => [:old_glibc, :legacy_cpus]}

      if metadata.lib_name =~ "x86_64-unknown-linux-gnu" do
        assert String.ends_with?(metadata.lib_name, "--legacy_cpus")
        assert String.ends_with?(metadata.file_name, "--legacy_cpus.so.tar.gz")
      end
    end
  end

  describe "get NIFs from metadata and download them" do
    setup do
      root_path = File.cwd!()
      nif_fixtures_dir = Path.join(root_path, "test/fixtures")
      checksum_sample_file = Path.join(nif_fixtures_dir, "checksum-sample-file.exs")
      checksum_sample = File.read!(checksum_sample_file)

      {:ok, nif_fixtures_dir: nif_fixtures_dir, checksum_sample: checksum_sample}
    end

    @tag :tmp_dir
    test "downloading precompiled NIFs for publishing a package", %{
      tmp_dir: tmp_dir,
      checksum_sample: checksum_sample,
      nif_fixtures_dir: nif_fixtures_dir
    } do
      passby = Passby.open()

      in_tmp(tmp_dir, fn ->
        File.write!("checksum-Elixir.RustlerPrecompilationExample.Native.exs", checksum_sample)

        Passby.expect_once(passby, fn conn ->
          file_name = List.last(conn.path_info)
          file = File.read!(Path.join([nif_fixtures_dir, "precompiled_nifs", file_name]))

          Passby.resp(conn, 200, file)
        end)

        result =
          capture_log(fn ->
            config =
              RustlerPrecompiled.Config.new(
                otp_app: :rustler_precompiled,
                module: RustlerPrecompilationExample.Native,
                base_cache_dir: tmp_dir,
                base_url: "http://localhost:#{passby.port}/download",
                version: "0.2.0",
                crate: "example",
                targets: @available_targets,
                nif_versions: @default_nif_versions,
                force_build: false
              )

            {:ok, metadata} = RustlerPrecompiled.build_metadata(config)

            assert {:ok, nifs_with_urls} = RustlerPrecompiled.nifs_from_metadata(metadata)

            assert [{lib_name, {url, []}} = first | _] = nifs_with_urls

            assert "libexample" <> _ = lib_name
            assert "http://localhost" <> _ = url

            results =
              RustlerPrecompiled.download_nif_artifacts_with_checksums!([first], all: true)

            assert [%{path: _, lib_name: _, checksum: _, checksum_algo: _}] = results
          end)

        assert result =~ "Downloading"
        assert result =~ "http://localhost:#{passby.port}/download"
        assert result =~ "NIF cached at"
      end)
    end
  end

  describe "nif_urls_from_metadata/1" do
    test "builds a list of tar gz urls and its variants" do
      base_url =
        "https://github.com/philss/rustler_precompilation_example/releases/download/v0.2.0"

      config =
        RustlerPrecompiled.Config.new(
          otp_app: :rustler_precompiled,
          module: RustlerPrecompilationExample.Native,
          base_url: base_url,
          version: "0.2.0",
          crate: "example",
          force_build: false,
          targets: @available_targets,
          variants: %{
            "x86_64-unknown-linux-gnu" => [
              old_glibc: fn -> false end,
              legacy_cpus: fn _config -> true end
            ]
          },
          nif_versions: @available_nif_versions
        )

      {:ok, metadata} = RustlerPrecompiled.build_metadata(config)

      assert {:ok, nif_urls} = RustlerPrecompiled.nif_urls_from_metadata(metadata)

      nif_versions_count = length(@available_nif_versions)
      targets_count = length(@available_targets)
      variants_count = 2

      assert length(nif_urls) == nif_versions_count * (targets_count + variants_count)

      assert Enum.sort(nif_urls) ==
               [
                 "example-v0.2.0-nif-2.14-x86_64-pc-windows-gnu.dll.tar.gz",
                 "example-v0.2.0-nif-2.14-x86_64-pc-windows-msvc.dll.tar.gz",
                 "example-v0.2.0-nif-2.15-x86_64-pc-windows-gnu.dll.tar.gz",
                 "example-v0.2.0-nif-2.15-x86_64-pc-windows-msvc.dll.tar.gz",
                 "example-v0.2.0-nif-2.16-x86_64-pc-windows-gnu.dll.tar.gz",
                 "example-v0.2.0-nif-2.16-x86_64-pc-windows-msvc.dll.tar.gz",
                 "example-v0.2.0-nif-2.17-x86_64-pc-windows-gnu.dll.tar.gz",
                 "example-v0.2.0-nif-2.17-x86_64-pc-windows-msvc.dll.tar.gz",
                 "example-v0.2.0-nif-2.18-x86_64-pc-windows-gnu.dll.tar.gz",
                 "example-v0.2.0-nif-2.18-x86_64-pc-windows-msvc.dll.tar.gz",
                 "libexample-v0.2.0-nif-2.14-aarch64-apple-darwin.so.tar.gz",
                 "libexample-v0.2.0-nif-2.14-aarch64-unknown-linux-gnu.so.tar.gz",
                 "libexample-v0.2.0-nif-2.14-aarch64-unknown-linux-musl.so.tar.gz",
                 "libexample-v0.2.0-nif-2.14-arm-unknown-linux-gnueabihf.so.tar.gz",
                 "libexample-v0.2.0-nif-2.14-riscv64gc-unknown-linux-gnu.so.tar.gz",
                 "libexample-v0.2.0-nif-2.14-x86_64-apple-darwin.so.tar.gz",
                 "libexample-v0.2.0-nif-2.14-x86_64-unknown-linux-gnu--legacy_cpus.so.tar.gz",
                 "libexample-v0.2.0-nif-2.14-x86_64-unknown-linux-gnu--old_glibc.so.tar.gz",
                 "libexample-v0.2.0-nif-2.14-x86_64-unknown-linux-gnu.so.tar.gz",
                 "libexample-v0.2.0-nif-2.14-x86_64-unknown-linux-musl.so.tar.gz",
                 "libexample-v0.2.0-nif-2.15-aarch64-apple-darwin.so.tar.gz",
                 "libexample-v0.2.0-nif-2.15-aarch64-unknown-linux-gnu.so.tar.gz",
                 "libexample-v0.2.0-nif-2.15-aarch64-unknown-linux-musl.so.tar.gz",
                 "libexample-v0.2.0-nif-2.15-arm-unknown-linux-gnueabihf.so.tar.gz",
                 "libexample-v0.2.0-nif-2.15-riscv64gc-unknown-linux-gnu.so.tar.gz",
                 "libexample-v0.2.0-nif-2.15-x86_64-apple-darwin.so.tar.gz",
                 "libexample-v0.2.0-nif-2.15-x86_64-unknown-linux-gnu--legacy_cpus.so.tar.gz",
                 "libexample-v0.2.0-nif-2.15-x86_64-unknown-linux-gnu--old_glibc.so.tar.gz",
                 "libexample-v0.2.0-nif-2.15-x86_64-unknown-linux-gnu.so.tar.gz",
                 "libexample-v0.2.0-nif-2.15-x86_64-unknown-linux-musl.so.tar.gz",
                 "libexample-v0.2.0-nif-2.16-aarch64-apple-darwin.so.tar.gz",
                 "libexample-v0.2.0-nif-2.16-aarch64-unknown-linux-gnu.so.tar.gz",
                 "libexample-v0.2.0-nif-2.16-aarch64-unknown-linux-musl.so.tar.gz",
                 "libexample-v0.2.0-nif-2.16-arm-unknown-linux-gnueabihf.so.tar.gz",
                 "libexample-v0.2.0-nif-2.16-riscv64gc-unknown-linux-gnu.so.tar.gz",
                 "libexample-v0.2.0-nif-2.16-x86_64-apple-darwin.so.tar.gz",
                 "libexample-v0.2.0-nif-2.16-x86_64-unknown-linux-gnu--legacy_cpus.so.tar.gz",
                 "libexample-v0.2.0-nif-2.16-x86_64-unknown-linux-gnu--old_glibc.so.tar.gz",
                 "libexample-v0.2.0-nif-2.16-x86_64-unknown-linux-gnu.so.tar.gz",
                 "libexample-v0.2.0-nif-2.16-x86_64-unknown-linux-musl.so.tar.gz",
                 "libexample-v0.2.0-nif-2.17-aarch64-apple-darwin.so.tar.gz",
                 "libexample-v0.2.0-nif-2.17-aarch64-unknown-linux-gnu.so.tar.gz",
                 "libexample-v0.2.0-nif-2.17-aarch64-unknown-linux-musl.so.tar.gz",
                 "libexample-v0.2.0-nif-2.17-arm-unknown-linux-gnueabihf.so.tar.gz",
                 "libexample-v0.2.0-nif-2.17-riscv64gc-unknown-linux-gnu.so.tar.gz",
                 "libexample-v0.2.0-nif-2.17-x86_64-apple-darwin.so.tar.gz",
                 "libexample-v0.2.0-nif-2.17-x86_64-unknown-linux-gnu--legacy_cpus.so.tar.gz",
                 "libexample-v0.2.0-nif-2.17-x86_64-unknown-linux-gnu--old_glibc.so.tar.gz",
                 "libexample-v0.2.0-nif-2.17-x86_64-unknown-linux-gnu.so.tar.gz",
                 "libexample-v0.2.0-nif-2.17-x86_64-unknown-linux-musl.so.tar.gz",
                 "libexample-v0.2.0-nif-2.18-aarch64-apple-darwin.so.tar.gz",
                 "libexample-v0.2.0-nif-2.18-aarch64-unknown-linux-gnu.so.tar.gz",
                 "libexample-v0.2.0-nif-2.18-aarch64-unknown-linux-musl.so.tar.gz",
                 "libexample-v0.2.0-nif-2.18-arm-unknown-linux-gnueabihf.so.tar.gz",
                 "libexample-v0.2.0-nif-2.18-riscv64gc-unknown-linux-gnu.so.tar.gz",
                 "libexample-v0.2.0-nif-2.18-x86_64-apple-darwin.so.tar.gz",
                 "libexample-v0.2.0-nif-2.18-x86_64-unknown-linux-gnu--legacy_cpus.so.tar.gz",
                 "libexample-v0.2.0-nif-2.18-x86_64-unknown-linux-gnu--old_glibc.so.tar.gz",
                 "libexample-v0.2.0-nif-2.18-x86_64-unknown-linux-gnu.so.tar.gz",
                 "libexample-v0.2.0-nif-2.18-x86_64-unknown-linux-musl.so.tar.gz"
               ]
               |> Enum.map(fn file_name -> "#{base_url}/#{file_name}" end)
    end

    test "does not build list of tar gz urls due to missing metadata field" do
      base_url =
        "https://github.com/philss/rustler_precompilation_example/releases/download/v0.2.0"

      config =
        RustlerPrecompiled.Config.new(
          otp_app: :rustler_precompiled,
          module: RustlerPrecompilationExample.Native,
          base_url: base_url,
          version: "0.2.0",
          crate: "example",
          force_build: false,
          targets: @available_targets,
          nif_versions: @available_nif_versions
        )

      {:ok, metadata} = RustlerPrecompiled.build_metadata(config)
      metadata = Map.drop(metadata, [:version])

      assert {:error, ^metadata} = RustlerPrecompiled.nif_urls_from_metadata(metadata)
    end
  end

  defmodule LoadData do
    def load_data do
      send(:load_data_fun_test, :load_data_called)
      :load_data
    end
  end

  def in_tmp(tmp_path, function) do
    path = Path.join([tmp_path, random_string(10)])

    try do
      File.rm_rf(path)
      File.mkdir_p!(path)
      File.cd!(path, function)
    after
      File.rm_rf(path)
      :ok
    end
  end

  defp random_string(len) do
    len
    |> :crypto.strong_rand_bytes()
    |> Base.encode64()
    |> binary_part(0, len)
  end

  def url_with_headers(file_name) do
    {"http://localhost:1234/download?file_name=#{file_name}&foo=bar",
     [{"authorization", "Token 123"}]}
  end

  describe "parse_ipfamily/1" do
    test "defaults to inet when nil" do
      assert RustlerPrecompiled.parse_ipfamily(nil) == :inet
    end

    test "parses valid values" do
      assert RustlerPrecompiled.parse_ipfamily("inet") == :inet
      assert RustlerPrecompiled.parse_ipfamily("inet6") == :inet6
      assert RustlerPrecompiled.parse_ipfamily("inet6fb4") == :inet6fb4
    end

    test "falls back to inet and warns on invalid value" do
      assert ExUnit.CaptureLog.capture_log(fn ->
               assert RustlerPrecompiled.parse_ipfamily("bogus") == :inet
             end) =~ "Ignoring invalid RUSTLER_PRECOMPILED_IPFAMILY"
    end
  end

  describe "parse_no_proxy/1" do
    test "returns empty list for nil" do
      assert RustlerPrecompiled.parse_no_proxy(nil) == []
    end

    test "returns empty list for empty string" do
      assert RustlerPrecompiled.parse_no_proxy("") == []
    end

    test "parses comma-separated hostnames" do
      assert RustlerPrecompiled.parse_no_proxy("localhost,example.com") ==
               [~c"localhost", ~c"example.com"]
    end

    test "trims whitespace around entries" do
      assert RustlerPrecompiled.parse_no_proxy("localhost , example.com") ==
               [~c"localhost", ~c"example.com"]
    end

    test "strips leading dots from domain suffixes" do
      assert RustlerPrecompiled.parse_no_proxy(".internal,.example.com") ==
               [~c"internal", ~c"example.com"]
    end

    test "ignores empty entries from trailing commas" do
      assert RustlerPrecompiled.parse_no_proxy("localhost,") == [~c"localhost"]
    end

    test "handles mixed entries" do
      result = RustlerPrecompiled.parse_no_proxy("localhost,127.0.0.1,.internal,example.com")
      assert result == [~c"localhost", ~c"127.0.0.1", ~c"internal", ~c"example.com"]
    end
  end

  describe "parse_proxy_auth/1" do
    test "returns nil for nil input" do
      assert RustlerPrecompiled.parse_proxy_auth(nil) == nil
    end

    test "returns nil for empty string" do
      assert RustlerPrecompiled.parse_proxy_auth("") == nil
    end

    test "parses username and password" do
      assert RustlerPrecompiled.parse_proxy_auth("user:password") == {~c"user", ~c"password"}
    end

    test "parses username with empty password" do
      assert RustlerPrecompiled.parse_proxy_auth("user:") == {~c"user", ~c""}
    end

    test "parses username only (no colon)" do
      assert RustlerPrecompiled.parse_proxy_auth("user") == {~c"user", ~c""}
    end

    test "handles password containing colons" do
      assert RustlerPrecompiled.parse_proxy_auth("user:pass:word:with:colons") ==
               {~c"user", ~c"pass:word:with:colons"}
    end

    test "handles complex JWT-style tokens" do
      userinfo = "container_name:jwt_eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.payload.signature"

      assert RustlerPrecompiled.parse_proxy_auth(userinfo) ==
               {~c"container_name",
                ~c"jwt_eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.payload.signature"}
    end
  end

  describe "redact_userinfo/1" do
    test "redacts userinfo from URL with credentials" do
      url = "http://user:password@proxy.example.com:8080"
      assert RustlerPrecompiled.redact_userinfo(url) == "http://[REDACTED]@proxy.example.com:8080"
    end

    test "returns URL unchanged when no userinfo present" do
      url = "http://proxy.example.com:8080"
      assert RustlerPrecompiled.redact_userinfo(url) == url
    end

    test "redacts complex JWT-style credentials" do
      url = "http://container:jwt_eyJhbGciOiJIUzI1NiJ9.payload@21.0.0.145:15004"
      assert RustlerPrecompiled.redact_userinfo(url) == "http://[REDACTED]@21.0.0.145:15004"
    end

    test "preserves path and query string" do
      url = "http://user:pass@proxy.example.com:8080/path?query=value"

      assert RustlerPrecompiled.redact_userinfo(url) ==
               "http://[REDACTED]@proxy.example.com:8080/path?query=value"
    end
  end
end
