Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796111841;
	b=zhBzf6IjhTWUOzx0KFfwOpoqAVeguNWgDAAQBETKRdSgN+SEOWnRo0A1xSlAGyIPOZWU
	 omYMoHvjIiOMHE8aao0zoPEYTHTZPOBku4Vzn5hqd9eA0uvnQGSsfALIM6tgQw2YzLwnF
	 NC/LAEO37eb6nTzRoLAcCPJGl4oXEZLZHeb33rAB1gWTe15p1k21MlvVCGIceuNIr7pkA
	 /B2pNRIqkSUatjt1FN5VMsV5l0KbWk6KPZYbW/ZcqVwflsPb7vJXiu98nCmFa6IYrEt78
	 yxR6v/J1ZRhd1USOwzBAlUyOy5+zOSqhdMgm80XAUkV7ktXdOF1MlaGw2vwrNSmV4vw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796111841;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:Received:
	 Received:From:To:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding:X-Spamd-Result:
	 X-Spam-Score:X-Spam-Level:X-Spam-Flag;
	bh=Sh9OIMyDWKbebyboKfEjWpRNt0xCali0gmLSUAJR2g0=;
	b=UrXIxT8EmgpyYYIYlFg6jRTxI3qkQVsHnNr8ynprTUSz1qIrAW4lvocoxLfl4oTM4gvX
	 tITP7b30DdvpoBLAfdlwjBRnSB8LYIinaNJWSkP02IWBg0rrEI8zBs/Z27IyNHP11/nos
	 nJ6A+x4vP197Hp/h/Ofw825syhAfkikmvl7Q7A2G0VpiS9FRr4sk3snENt+NOzkpV7ZgP
	 ZuC93WLhQanUcOYyeuCwpNmulUcqM1AbHvixM8YAMCDF2DFliMmkmTmebKjvurfiBpHL5
	 47B98XBzteysG/b/+Iq30y6qkHSNIrT5WnxpTR/5CDCSQoAMItPDEQdBqz+1kJtGFZg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=fEtbklZc;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=fEtbklZc;
	arc=none smtp.remote-ip=195.135.223.130
Received: from smtp-out1.suse.de (smtp-out1.suse.de [195.135.223.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16382606A339
	for <linux-btrfs@vger.kernel.org>; Tue,  1 Dec 2026 07:57:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 16382606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=fEtbklZc;
	dkim=pass (1024-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=fEtbklZc
Received: from imap1.dmz-prg2.suse.org (unknown [10.150.64.97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out1.suse.de (Postfix) with ESMTPS id 4840B223AF
	for <linux-btrfs@vger.kernel.org>; Tue,  1 Dec 2026 07:57:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.com; s=susede1;
	t=1796111838; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=Sh9OIMyDWKbebyboKfEjWpRNt0xCali0gmLSUAJR2g0=;
	b=fEtbklZcuZdDO2RhLIO3z0+830zEeJK7SdPLVUnhGkl94IOOz/Rz2MfGrPgf03vUMi6vYU
	Gp2TztJXCjtKgPtLUsX8WWHOuu6/Y2MTK1GBMVqJL/pnqCUzrf2ZwyvSmu2cBiBkguyC8O
	HS3F/8Km74bA6+vX+uQ9uLYMO9mLNYc=
Authentication-Results: smtp-out1.suse.de;
	none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.com; s=susede1;
	t=1796111838; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=Sh9OIMyDWKbebyboKfEjWpRNt0xCali0gmLSUAJR2g0=;
	b=fEtbklZcuZdDO2RhLIO3z0+830zEeJK7SdPLVUnhGkl94IOOz/Rz2MfGrPgf03vUMi6vYU
	Gp2TztJXCjtKgPtLUsX8WWHOuu6/Y2MTK1GBMVqJL/pnqCUzrf2ZwyvSmu2cBiBkguyC8O
	HS3F/8Km74bA6+vX+uQ9uLYMO9mLNYc=
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id D9CCA134E9
	for <linux-btrfs@vger.kernel.org>; Tue,  1 Dec 2026 07:57:16 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id WbkGJ9h9DmsnMgAAD6G6ig:T3
	(envelope-from <wqu@suse.com>)
	for <linux-btrfs@vger.kernel.org>; Tue, 01 Dec 2026 07:57:16 +0000
From: Qu Wenruo <wqu@suse.com>
To: linux-btrfs@vger.kernel.org
Subject: [PATCH 02/15] btrfs-progs: rust: add btrfs-rs with inspect-internal dump-super
Date: Tue,  1 Dec 2026 18:26:37 +1030
Message-ID: <794b242fd495eee5259c0a2677e0a10e84aead58.1796111695.git.wqu@suse.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <cover.1796111695.git.wqu@suse.com>
References: <cover.1796111695.git.wqu@suse.com>
X-Mailing-List: linux-btrfs@vger.kernel.org
List-Id: <linux-btrfs.vger.kernel.org>
List-Post: <mailto:linux-btrfs@vger.kernel.org>
List-Help: <mailto:linux-btrfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-btrfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-btrfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-btrfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Spamd-Result: default: False [-11.80 / 50.00];
	SUSE_INTERNAL_BYPASS(-9.00)[];
	BAYES_HAM(-3.00)[100.00%];
	MID_CONTAINS_FROM(1.00)[];
	NEURAL_HAM_LONG(-1.00)[-1.000];
	R_MISSING_CHARSET(0.50)[];
	NEURAL_HAM_SHORT(-0.20)[-0.999];
	MIME_GOOD(-0.10)[text/plain];
	RCPT_COUNT_ONE(0.00)[1];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	ARC_NA(0.00)[];
	DKIM_SIGNED(0.00)[suse.com:s=susede1];
	DBL_BLOCKED_OPENRESOLVER(0.00)[suse.com:email,imap1.dmz-prg2.suse.org:helo];
	FROM_EQ_ENVFROM(0.00)[];
	FROM_HAS_DN(0.00)[];
	MIME_TRACE(0.00)[0:+];
	RCVD_COUNT_TWO(0.00)[2];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	TO_DN_NONE(0.00)[];
	PREVIOUSLY_DELIVERED(0.00)[linux-btrfs@vger.kernel.org];
	RCVD_TLS_ALL(0.00)[]
X-Spam-Score: -11.80
X-Spam-Level: 
X-Spam-Flag: NO

Add the btrfs-rs binary, with the same command and subcommand layout as
btrfs, parsed by clap. Only "inspect-internal dump-super" exists so far.

It has the same output and options as the C version, except for the
deprecated -i and "-s <bytenr>". The options -a, -s and --bytenr are
mutually exclusive instead of the last one winning.

Commands are one module per C file in cmds/. Printing keys and chunk
items is in print_tree.rs, as other commands will print them too.

The superblock checksum is verified for all four csum types, with the
crc32c, xxhash-rust, sha2 and blake2 crates, in disk/csum.rs. Zoned
devices are not handled yet.

The disk module gets super_offset().

Signed-off-by: Qu Wenruo <wqu@suse.com>
---
 rust/Cargo.lock                     | 288 ++++++++++++-
 rust/Cargo.toml                     |   5 +
 rust/README.md                      |   3 +
 rust/src/cmds/inspect_dump_super.rs | 227 ++++++++++
 rust/src/cmds/inspect_internal.rs   |  23 +
 rust/src/cmds/mod.rs                |  24 ++
 rust/src/disk/consts.rs             |   9 +
 rust/src/disk/csum.rs               |  49 +++
 rust/src/disk/mod.rs                |   3 +
 rust/src/main.rs                    |  49 +++
 rust/src/messages.rs                |  21 +
 rust/src/print_tree.rs              | 632 ++++++++++++++++++++++++++++
 rust/src/sizes.rs                   |   3 +
 rust/src/util.rs                    |  11 +
 rust/tests/parse.rs                 |   9 +-
 15 files changed, 1354 insertions(+), 2 deletions(-)
 create mode 100644 rust/src/cmds/inspect_dump_super.rs
 create mode 100644 rust/src/cmds/inspect_internal.rs
 create mode 100644 rust/src/cmds/mod.rs
 create mode 100644 rust/src/disk/csum.rs
 create mode 100644 rust/src/main.rs
 create mode 100644 rust/src/messages.rs
 create mode 100644 rust/src/print_tree.rs
 create mode 100644 rust/src/util.rs

diff --git a/rust/Cargo.lock b/rust/Cargo.lock
index 293784f98fda..51750379a617 100644
--- a/rust/Cargo.lock
+++ b/rust/Cargo.lock
@@ -2,13 +2,211 @@
 # It is not intended for manual editing.
 version = 4
 
+[[package]]
+name = "anstream"
+version = "1.0.0"
+source = "registry+https://github.com/rust-lang/crates.io-index"
+checksum = "824a212faf96e9acacdbd09febd34438f8f711fb84e09a8916013cd7815ca28d"
+dependencies = [
+ "anstyle",
+ "anstyle-parse",
+ "anstyle-query",
+ "anstyle-wincon",
+ "colorchoice",
+ "is_terminal_polyfill",
+ "utf8parse",
+]
+
+[[package]]
+name = "anstyle"
+version = "1.0.14"
+source = "registry+https://github.com/rust-lang/crates.io-index"
+checksum = "940b3a0ca603d1eade50a4846a2afffd5ef57a9feac2c0e2ec2e14f9ead76000"
+
+[[package]]
+name = "anstyle-parse"
+version = "1.0.0"
+source = "registry+https://github.com/rust-lang/crates.io-index"
+checksum = "52ce7f38b242319f7cabaa6813055467063ecdc9d355bbb4ce0c68908cd8130e"
+dependencies = [
+ "utf8parse",
+]
+
+[[package]]
+name = "anstyle-query"
+version = "1.1.5"
+source = "registry+https://github.com/rust-lang/crates.io-index"
+checksum = "40c48f72fd53cd289104fc64099abca73db4166ad86ea0b4341abe65af83dadc"
+dependencies = [
+ "windows-sys",
+]
+
+[[package]]
+name = "anstyle-wincon"
+version = "3.0.11"
+source = "registry+https://github.com/rust-lang/crates.io-index"
+checksum = "291e6a250ff86cd4a820112fb8898808a366d8f9f58ce16d1f538353ad55747d"
+dependencies = [
+ "anstyle",
+ "once_cell_polyfill",
+ "windows-sys",
+]
+
+[[package]]
+name = "blake2"
+version = "0.10.6"
+source = "registry+https://github.com/rust-lang/crates.io-index"
+checksum = "46502ad458c9a52b69d4d4d32775c788b7a1b85e8bc9d482d92250fc0e3f8efe"
+dependencies = [
+ "digest",
+]
+
+[[package]]
+name = "block-buffer"
+version = "0.10.4"
+source = "registry+https://github.com/rust-lang/crates.io-index"
+checksum = "3078c7629b62d3f0439517fa394996acacc5cbc91c5a20d8c658e77abd503a71"
+dependencies = [
+ "generic-array",
+]
+
 [[package]]
 name = "btrfs-rs"
 version = "0.0.0"
 dependencies = [
+ "blake2",
+ "clap",
+ "crc32c",
+ "sha2",
+ "xxhash-rust",
  "zerocopy",
 ]
 
+[[package]]
+name = "cfg-if"
+version = "1.0.5"
+source = "registry+https://github.com/rust-lang/crates.io-index"
+checksum = "4e7648175b45a9a48536d676f68d918270699102aa8dab5496df06904c914600"
+
+[[package]]
+name = "clap"
+version = "4.6.10"
+source = "registry+https://github.com/rust-lang/crates.io-index"
+checksum = "50066ca966813ca8957ee15361752f19424a8ff620dbe9c8993d9f99d99b04b3"
+dependencies = [
+ "clap_builder",
+ "clap_derive",
+]
+
+[[package]]
+name = "clap_builder"
+version = "4.6.10"
+source = "registry+https://github.com/rust-lang/crates.io-index"
+checksum = "a0ed97c96ef4efb3cc84e09fa388df4463e7cc3224ec38d7b1d9e45749333590"
+dependencies = [
+ "anstream",
+ "anstyle",
+ "clap_lex",
+ "strsim",
+]
+
+[[package]]
+name = "clap_derive"
+version = "4.6.9"
+source = "registry+https://github.com/rust-lang/crates.io-index"
+checksum = "b4c174f11f949b9ca8c60580925e282b9cbd5454750e506f08648b2038080cd7"
+dependencies = [
+ "heck",
+ "proc-macro2",
+ "quote",
+ "syn 3.0.10",
+]
+
+[[package]]
+name = "clap_lex"
+version = "1.1.2"
+source = "registry+https://github.com/rust-lang/crates.io-index"
+checksum = "e0921b3876b3a1df8a1c9f912e7f94342458022c2e84288015893d83c4d62a79"
+
+[[package]]
+name = "colorchoice"
+version = "1.0.5"
+source = "registry+https://github.com/rust-lang/crates.io-index"
+checksum = "1d07550c9036bf2ae0c684c4297d503f838287c83c53686d05370d0e139ae570"
+
+[[package]]
+name = "cpufeatures"
+version = "0.2.17"
+source = "registry+https://github.com/rust-lang/crates.io-index"
+checksum = "59ed5838eebb26a2bb2e58f6d5b5316989ae9d08bab10e0e6d103e656d1b0280"
+dependencies = [
+ "libc",
+]
+
+[[package]]
+name = "crc32c"
+version = "0.6.9"
+source = "registry+https://github.com/rust-lang/crates.io-index"
+checksum = "7f132a176423ee852e8f0a35d43088d1850966b50745be818a88b76f64b1c6cb"
+dependencies = [
+ "rustc_version",
+]
+
+[[package]]
+name = "crypto-common"
+version = "0.1.7"
+source = "registry+https://github.com/rust-lang/crates.io-index"
+checksum = "78c8292055d1c1df0cce5d180393dc8cce0abec0a7102adb6c7b1eef6016d60a"
+dependencies = [
+ "generic-array",
+ "typenum",
+]
+
+[[package]]
+name = "digest"
+version = "0.10.7"
+source = "registry+https://github.com/rust-lang/crates.io-index"
+checksum = "9ed9a281f7bc9b7576e61468ba615a66a5c8cfdff42420a70aa82701a3b1e292"
+dependencies = [
+ "block-buffer",
+ "crypto-common",
+ "subtle",
+]
+
+[[package]]
+name = "generic-array"
+version = "0.14.7"
+source = "registry+https://github.com/rust-lang/crates.io-index"
+checksum = "85649ca51fd72272d7821adaf274ad91c288277713d9c18820d8499a7ff69e9a"
+dependencies = [
+ "typenum",
+ "version_check",
+]
+
+[[package]]
+name = "heck"
+version = "0.5.0"
+source = "registry+https://github.com/rust-lang/crates.io-index"
+checksum = "2304e00983f87ffb38b55b444b5e3b60a884b5d30c0fca7d82fe33449bbe55ea"
+
+[[package]]
+name = "is_terminal_polyfill"
+version = "1.70.2"
+source = "registry+https://github.com/rust-lang/crates.io-index"
+checksum = "a6cb138bb79a146c1bd460005623e142ef0181e3d0219cb493e02f7d08a35695"
+
+[[package]]
+name = "libc"
+version = "0.2.191"
+source = "registry+https://github.com/rust-lang/crates.io-index"
+checksum = "65cd87c9a6d60536580b316ad985726104730a5151c99845f2490428ef91240a"
+
+[[package]]
+name = "once_cell_polyfill"
+version = "1.70.2"
+source = "registry+https://github.com/rust-lang/crates.io-index"
+checksum = "384b8ab6d37215f3c5301a95a4accb5d64aa607f1fcb26a11b5303878451b4fe"
+
 [[package]]
 name = "proc-macro2"
 version = "1.0.107"
@@ -27,6 +225,44 @@ dependencies = [
  "proc-macro2",
 ]
 
+[[package]]
+name = "rustc_version"
+version = "0.4.1"
+source = "registry+https://github.com/rust-lang/crates.io-index"
+checksum = "cfcb3a22ef46e85b45de6ee7e79d063319ebb6594faafcf1c225ea92ab6e9b92"
+dependencies = [
+ "semver",
+]
+
+[[package]]
+name = "semver"
+version = "1.0.28"
+source = "registry+https://github.com/rust-lang/crates.io-index"
+checksum = "8a7852d02fc848982e0c167ef163aaff9cd91dc640ba85e263cb1ce46fae51cd"
+
+[[package]]
+name = "sha2"
+version = "0.10.9"
+source = "registry+https://github.com/rust-lang/crates.io-index"
+checksum = "a7507d819769d01a365ab707794a4084392c824f54a7a6a7862f8c3d0892b283"
+dependencies = [
+ "cfg-if",
+ "cpufeatures",
+ "digest",
+]
+
+[[package]]
+name = "strsim"
+version = "0.11.1"
+source = "registry+https://github.com/rust-lang/crates.io-index"
+checksum = "7da8b5736845d9f2fcb837ea5d9e2628564b3b043a70948a3f0b778838c5fb4f"
+
+[[package]]
+name = "subtle"
+version = "2.6.1"
+source = "registry+https://github.com/rust-lang/crates.io-index"
+checksum = "13c2bddecc57b384dee18652358fb23172facb8a2c51ccc10d74c157bdea3292"
+
 [[package]]
 name = "syn"
 version = "2.0.119"
@@ -38,12 +274,62 @@ dependencies = [
  "unicode-ident",
 ]
 
+[[package]]
+name = "syn"
+version = "3.0.10"
+source = "registry+https://github.com/rust-lang/crates.io-index"
+checksum = "4ae9ccbea3a7b0b09443036490c8f34a8b1b760fd345e5c0dae0aac718faea79"
+dependencies = [
+ "proc-macro2",
+ "quote",
+ "unicode-ident",
+]
+
+[[package]]
+name = "typenum"
+version = "1.20.1"
+source = "registry+https://github.com/rust-lang/crates.io-index"
+checksum = "b6f5e870be6c3b371b77fe0ee0bafb859fa4964b4404c27de1d380043c4dda20"
+
 [[package]]
 name = "unicode-ident"
 version = "1.0.27"
 source = "registry+https://github.com/rust-lang/crates.io-index"
 checksum = "a2c754d6c33795a1c324727428e5a7dedb5b06195f9890bdbcba760d3e246563"
 
+[[package]]
+name = "utf8parse"
+version = "0.2.2"
+source = "registry+https://github.com/rust-lang/crates.io-index"
+checksum = "06abde3611657adf66d383f00b093d7faecc7fa57071cce2578660c9f1010821"
+
+[[package]]
+name = "version_check"
+version = "0.9.5"
+source = "registry+https://github.com/rust-lang/crates.io-index"
+checksum = "0b928f33d975fc6ad9f86c8f283853ad26bdd5b10b7f1542aa2fa15e2289105a"
+
+[[package]]
+name = "windows-link"
+version = "0.2.1"
+source = "registry+https://github.com/rust-lang/crates.io-index"
+checksum = "f0805222e57f7521d6a62e36fa9163bc891acd422f971defe97d64e70d0a4fe5"
+
+[[package]]
+name = "windows-sys"
+version = "0.61.2"
+source = "registry+https://github.com/rust-lang/crates.io-index"
+checksum = "ae137229bcbd6cdf0f7b80a31df61766145077ddf49416a728b02cb3921ff3fc"
+dependencies = [
+ "windows-link",
+]
+
+[[package]]
+name = "xxhash-rust"
+version = "0.8.21"
+source = "registry+https://github.com/rust-lang/crates.io-index"
+checksum = "40de123dbb523ebcc00d61ec01840ad192578afc378d859f3429caa38308fad5"
+
 [[package]]
 name = "zerocopy"
 version = "0.8.66"
@@ -61,5 +347,5 @@ checksum = "f89bca3b96ceb3cfcb4572790402f977442270d252b9a8504ebc258760c55f94"
 dependencies = [
  "proc-macro2",
  "quote",
- "syn",
+ "syn 2.0.119",
 ]
diff --git a/rust/Cargo.toml b/rust/Cargo.toml
index bc832e7218f8..1353123f34aa 100644
--- a/rust/Cargo.toml
+++ b/rust/Cargo.toml
@@ -8,3 +8,8 @@ publish = false
 
 [dependencies]
 zerocopy = { version = "0.8", features = ["derive"] }
+clap = { version = "4", features = ["derive"] }
+crc32c = "0.6"
+xxhash-rust = { version = "0.8", features = ["xxh64"] }
+sha2 = "0.10"
+blake2 = "0.10"
diff --git a/rust/README.md b/rust/README.md
index b2b3c9446ac2..b1e88f9a6b82 100644
--- a/rust/README.md
+++ b/rust/README.md
@@ -11,6 +11,9 @@ For evaluation only. Not part of the default build and not installed.
 ## Layout
 
 - `src/disk/`: on-disk format definitions (no I/O).
+- `src/main.rs`, `src/cmds/`: the `btrfs-rs` command, with the same command and
+  subcommand layout as `btrfs`. Implemented so far: `inspect-internal
+  dump-super`.
 
 ## Building
 
diff --git a/rust/src/cmds/inspect_dump_super.rs b/rust/src/cmds/inspect_dump_super.rs
new file mode 100644
index 000000000000..df5394c12338
--- /dev/null
+++ b/rust/src/cmds/inspect_dump_super.rs
@@ -0,0 +1,227 @@
+//! `btrfs-rs inspect-internal dump-super`, see `cmds/inspect-dump-super.c`.
+//!
+//! The deprecated options of the C version are not supported: `-i`, and `-s`
+//! with a byte offset (use `--bytenr`).
+
+use std::fs::File;
+use std::io::{self, BufWriter, Seek, SeekFrom, Write};
+use std::os::unix::fs::{FileExt, FileTypeExt};
+use std::path::{Path, PathBuf};
+
+use btrfs_rs::disk::consts::{magic, super_offset, SUPER_INFO_SIZE, SUPER_MIRROR_MAX};
+use btrfs_rs::disk::SuperBlock;
+use clap::Args as ClapArgs;
+use zerocopy::{FromZeros, IntoBytes};
+
+use super::{Failed, Result};
+use crate::messages::{error, error_flushing, strerror};
+use crate::print_tree::print_superblock;
+
+#[derive(ClapArgs)]
+#[command(override_usage = "btrfs-rs inspect-internal dump-super [options] device [device...]")]
+pub struct Args {
+    /// print full superblock information, backup roots etc.
+    #[arg(short, long)]
+    full: bool,
+
+    /// print information about all superblocks
+    #[arg(short, long, conflicts_with_all = ["mirror", "bytenr"])]
+    all: bool,
+
+    /// specify which copy to print out (values: 0, 1, 2)
+    #[arg(
+        short = 's',
+        long = "super",
+        value_name = "NUMBER",
+        value_parser = clap::value_parser!(u8).range(..3),
+        conflicts_with = "bytenr"
+    )]
+    mirror: Option<u8>,
+
+    /// attempt to dump superblocks with bad magic
+    #[arg(short = 'F', long)]
+    force: bool,
+
+    /// specify alternate superblock offset
+    #[arg(long, value_name = "BYTENR")]
+    bytenr: Option<u64>,
+
+    #[arg(required = true, value_name = "device")]
+    devices: Vec<PathBuf>,
+}
+
+fn load_and_dump_sb(
+    out: &mut impl Write,
+    path: &Path,
+    sb_bytenr: u64,
+    full: bool,
+    force: bool,
+) -> Result {
+    let name = path.display();
+
+    let mut file = match File::open(path) {
+        Ok(file) => file,
+        Err(e) => {
+            error_flushing(out, format!("cannot open {name}: {}", strerror(&e)));
+            return Err(Failed);
+        }
+    };
+    let file_type = match file.metadata() {
+        Ok(metadata) => metadata.file_type(),
+        Err(e) => {
+            error_flushing(
+                out,
+                format!(
+                    "unable to stat {name} to when loading superblock: {}",
+                    strerror(&e)
+                ),
+            );
+            return Err(Failed);
+        }
+    };
+    if file_type.is_block_device() || file_type.is_file() {
+        let last_byte = match file.seek(SeekFrom::End(0)) {
+            Ok(last_byte) => last_byte,
+            Err(e) => {
+                error_flushing(
+                    out,
+                    format!("cannot read end of file {name}: {}", strerror(&e)),
+                );
+                return Err(Failed);
+            }
+        };
+        // No such superblock copy on a device this small
+        if sb_bytenr > last_byte {
+            return Ok(());
+        }
+    }
+
+    let mut sb = SuperBlock::new_zeroed();
+    match file.read_at(sb.as_mut_bytes(), sb_bytenr) {
+        Ok(SUPER_INFO_SIZE) => {}
+        // The device is too short for this copy
+        Ok(0) => return Ok(()),
+        Ok(read) => {
+            error_flushing(
+                out,
+                format!(
+                    "failed to read the superblock on {name} at {sb_bytenr} read {read}/{SUPER_INFO_SIZE} bytes"
+                ),
+            );
+            error("error = 'Success', errno = 0");
+            return Err(Failed);
+        }
+        Err(e) => {
+            error_flushing(
+                out,
+                format!(
+                    "failed to read the superblock on {name} at {sb_bytenr} read {}/{SUPER_INFO_SIZE} bytes",
+                    u64::MAX
+                ),
+            );
+            error(format!(
+                "error = '{}', errno = {}",
+                strerror(&e),
+                e.raw_os_error().unwrap_or(0)
+            ));
+            return Err(Failed);
+        }
+    }
+
+    writeln!(out, "superblock: bytenr={sb_bytenr}, device={name}")?;
+    writeln!(
+        out,
+        "---------------------------------------------------------"
+    )?;
+    if sb.magic.get() != magic::BTRFS && !force {
+        error_flushing(
+            out,
+            format!(
+                "bad magic on superblock on {name} at {sb_bytenr} (use --force to dump it anyway)"
+            ),
+        );
+        return Err(Failed);
+    }
+    print_superblock(out, &sb, full)?;
+    writeln!(out)?;
+    Ok(())
+}
+
+pub fn run(args: Args) -> Result {
+    let sb_bytenr = match (args.mirror, args.bytenr) {
+        (Some(mirror), _) => super_offset(usize::from(mirror)),
+        (None, Some(bytenr)) => bytenr,
+        (None, None) => super_offset(0),
+    };
+    let mut out = BufWriter::new(io::stdout().lock());
+
+    for path in &args.devices {
+        if args.all {
+            for mirror in 0..SUPER_MIRROR_MAX {
+                let sb_bytenr = super_offset(mirror);
+                load_and_dump_sb(&mut out, path, sb_bytenr, args.full, args.force)?;
+            }
+        } else {
+            load_and_dump_sb(&mut out, path, sb_bytenr, args.full, args.force)?;
+        }
+    }
+    out.flush()?;
+    Ok(())
+}
+
+#[cfg(test)]
+mod tests {
+    use super::*;
+
+    /// A device file with one superblock at the primary location, removed on
+    /// drop.
+    struct TestDevice(PathBuf);
+
+    impl TestDevice {
+        fn new(name: &str, magic: u64) -> TestDevice {
+            let path =
+                std::env::temp_dir().join(format!("btrfs-rs-{}-{name}.img", std::process::id()));
+            let mut sb = SuperBlock::new_zeroed();
+            sb.magic = magic.into();
+
+            let mut image = vec![0u8; super_offset(0) as usize];
+            image.extend_from_slice(sb.as_bytes());
+            std::fs::write(&path, image).unwrap();
+            TestDevice(path)
+        }
+
+        /// The result, and the number of bytes written
+        fn dump(&self, bytenr: u64, force: bool) -> (Result, usize) {
+            let mut out = Vec::new();
+            let result = load_and_dump_sb(&mut out, &self.0, bytenr, false, force);
+            (result, out.len())
+        }
+    }
+
+    impl Drop for TestDevice {
+        fn drop(&mut self) {
+            let _ = std::fs::remove_file(&self.0);
+        }
+    }
+
+    #[test]
+    fn bad_magic_needs_force() {
+        let device = TestDevice::new("magic", 0);
+        assert!(device.dump(super_offset(0), false).0.is_err());
+        assert!(device.dump(super_offset(0), true).0.is_ok());
+    }
+
+    #[test]
+    fn a_copy_beyond_the_end_of_the_device_is_skipped() {
+        let device = TestDevice::new("end", magic::BTRFS);
+        let (result, written) = device.dump(super_offset(1), false);
+        assert!(result.is_ok());
+        assert_eq!(written, 0);
+    }
+
+    #[test]
+    fn a_partial_copy_is_an_error() {
+        let device = TestDevice::new("partial", magic::BTRFS);
+        assert!(device.dump(super_offset(0) + 100, false).0.is_err());
+    }
+}
diff --git a/rust/src/cmds/inspect_internal.rs b/rust/src/cmds/inspect_internal.rs
new file mode 100644
index 000000000000..617f113c1d0f
--- /dev/null
+++ b/rust/src/cmds/inspect_internal.rs
@@ -0,0 +1,23 @@
+//! `btrfs-rs inspect-internal`, see `cmds/inspect.c`.
+
+use clap::{Args as ClapArgs, Subcommand};
+
+use super::{inspect_dump_super, Result};
+
+#[derive(ClapArgs)]
+pub struct Args {
+    #[command(subcommand)]
+    command: Command,
+}
+
+#[derive(Subcommand)]
+enum Command {
+    /// Dump superblock from a device in a textual form
+    DumpSuper(inspect_dump_super::Args),
+}
+
+pub fn run(args: Args) -> Result {
+    match args.command {
+        Command::DumpSuper(args) => inspect_dump_super::run(args),
+    }
+}
diff --git a/rust/src/cmds/mod.rs b/rust/src/cmds/mod.rs
new file mode 100644
index 000000000000..8b331f6e27ee
--- /dev/null
+++ b/rust/src/cmds/mod.rs
@@ -0,0 +1,24 @@
+//! One module per command, named like the C files in `cmds/`.
+
+use std::io;
+
+use crate::messages::{error, strerror};
+
+pub mod inspect_dump_super;
+pub mod inspect_internal;
+
+/// The command has failed and already reported why. The exit status is 1.
+#[derive(Debug)]
+pub struct Failed;
+
+pub type Result = std::result::Result<(), Failed>;
+
+impl From<io::Error> for Failed {
+    /// Failure to write the output. A closed pipe is not worth a message.
+    fn from(e: io::Error) -> Failed {
+        if e.kind() != io::ErrorKind::BrokenPipe {
+            error(format!("failed to write output: {}", strerror(&e)));
+        }
+        Failed
+    }
+}
diff --git a/rust/src/disk/consts.rs b/rust/src/disk/consts.rs
index 981308582389..33aa5cb6f14e 100644
--- a/rust/src/disk/consts.rs
+++ b/rust/src/disk/consts.rs
@@ -524,3 +524,12 @@ pub const SUPER_INFO_SIZE: usize = SZ_4K;
 pub const SUPER_MIRROR_MAX: usize = 3;
 /// Mirror spacing shift (`BTRFS_SUPER_MIRROR_SHIFT`, `disk-io.h`).
 pub const SUPER_MIRROR_SHIFT: u32 = 12;
+
+/// Offset of superblock copy `mirror` (`btrfs_sb_offset()`).
+pub const fn super_offset(mirror: usize) -> u64 {
+    if mirror == 0 {
+        SUPER_INFO_OFFSET
+    } else {
+        (SZ_16K as u64) << (SUPER_MIRROR_SHIFT * mirror as u32)
+    }
+}
diff --git a/rust/src/disk/csum.rs b/rust/src/disk/csum.rs
new file mode 100644
index 000000000000..c718b8a150dd
--- /dev/null
+++ b/rust/src/disk/csum.rs
@@ -0,0 +1,49 @@
+//! Checksum types, as listed in `btrfs_csums[]`.
+
+use crate::disk::consts::{csum_type, limits};
+use blake2::digest::consts::U32;
+use blake2::{Blake2b, Digest};
+use sha2::Sha256;
+
+pub struct Info {
+    pub name: &'static str,
+    pub size: usize,
+}
+
+pub fn info(csum_type: u16) -> Option<Info> {
+    match csum_type {
+        csum_type::CRC32 => Some(Info {
+            name: "crc32c",
+            size: 4,
+        }),
+        csum_type::XXHASH => Some(Info {
+            name: "xxhash64",
+            size: 8,
+        }),
+        csum_type::SHA256 => Some(Info {
+            name: "sha256",
+            size: 32,
+        }),
+        csum_type::BLAKE2 => Some(Info {
+            name: "blake2b",
+            size: 32,
+        }),
+        _ => None,
+    }
+}
+
+/// The checksum of `data`, padded with zeros to `CSUM_SIZE`. `None` for an
+/// unknown type.
+pub fn compute(csum_type: u16, data: &[u8]) -> Option<[u8; limits::CSUM_SIZE]> {
+    let mut out = [0u8; limits::CSUM_SIZE];
+    match csum_type {
+        csum_type::CRC32 => out[..4].copy_from_slice(&crc32c::crc32c(data).to_le_bytes()),
+        csum_type::XXHASH => {
+            out[..8].copy_from_slice(&xxhash_rust::xxh64::xxh64(data, 0).to_le_bytes())
+        }
+        csum_type::SHA256 => out.copy_from_slice(&Sha256::digest(data)),
+        csum_type::BLAKE2 => out.copy_from_slice(&Blake2b::<U32>::digest(data)),
+        _ => return None,
+    }
+    Some(out)
+}
diff --git a/rust/src/disk/mod.rs b/rust/src/disk/mod.rs
index 6e7f2329e26b..104ea54b159e 100644
--- a/rust/src/disk/mod.rs
+++ b/rust/src/disk/mod.rs
@@ -6,6 +6,8 @@
 //! has a compile-time size check. There is no I/O and no parsing logic here;
 //! read them with `zerocopy`, e.g. `SuperBlock::ref_from_bytes(buf)`.
 //!
+//! [`csum`] computes the checksums.
+//!
 //! Flexible array members (`btrfs_leaf`, `btrfs_node`, `btrfs_stripe_extent`)
 //! have no struct: a leaf is a [`Header`] followed by [`Item`]s, a node a header
 //! followed by [`KeyPtr`]s, and a stripe extent is a sequence of
@@ -15,6 +17,7 @@
 
 pub mod btrfs_tree;
 pub mod consts;
+pub mod csum;
 
 pub use btrfs_tree::*;
 pub use zerocopy::little_endian::{U16 as Le16, U32 as Le32, U64 as Le64};
diff --git a/rust/src/main.rs b/rust/src/main.rs
new file mode 100644
index 000000000000..06a2a8da25ac
--- /dev/null
+++ b/rust/src/main.rs
@@ -0,0 +1,49 @@
+mod cmds;
+mod messages;
+mod print_tree;
+mod util;
+
+use std::process::ExitCode;
+
+use clap::{Parser, Subcommand};
+
+/// Same command and subcommand layout as `btrfs`.
+#[derive(Parser)]
+#[command(
+    name = "btrfs-rs",
+    version,
+    about = "Experimental Rust implementation of btrfs-progs",
+    infer_subcommands = true,
+    arg_required_else_help = true
+)]
+struct Cli {
+    #[command(subcommand)]
+    command: Command,
+}
+
+#[derive(Subcommand)]
+enum Command {
+    /// Query various internal information
+    InspectInternal(cmds::inspect_internal::Args),
+}
+
+fn clap_exit(e: clap::Error) -> ExitCode {
+    let _ = e.print();
+    // Usage errors exit with 1 like `btrfs`, help and version with 0
+    ExitCode::from(if e.use_stderr() { 1 } else { 0 })
+}
+
+fn main() -> ExitCode {
+    let cli = match Cli::try_parse() {
+        Ok(cli) => cli,
+        Err(e) => return clap_exit(e),
+    };
+
+    let result = match cli.command {
+        Command::InspectInternal(args) => cmds::inspect_internal::run(args),
+    };
+    match result {
+        Ok(()) => ExitCode::SUCCESS,
+        Err(cmds::Failed) => ExitCode::FAILURE,
+    }
+}
diff --git a/rust/src/messages.rs b/rust/src/messages.rs
new file mode 100644
index 000000000000..6e7d713d132e
--- /dev/null
+++ b/rust/src/messages.rs
@@ -0,0 +1,21 @@
+use std::fmt::Display;
+use std::io::{self, Write};
+
+pub fn error(msg: impl Display) {
+    eprintln!("ERROR: {msg}");
+}
+
+/// Flush the buffered output first, so that it shows up before the message.
+pub fn error_flushing(out: &mut impl Write, msg: impl Display) {
+    let _ = out.flush();
+    error(msg);
+}
+
+/// The text of an I/O error without the "(os error N)" suffix, like `%m`.
+pub fn strerror(e: &io::Error) -> String {
+    let text = e.to_string();
+    match text.find(" (os error") {
+        Some(end) => text[..end].to_string(),
+        None => text,
+    }
+}
diff --git a/rust/src/print_tree.rs b/rust/src/print_tree.rs
new file mode 100644
index 000000000000..61ab5549be49
--- /dev/null
+++ b/rust/src/print_tree.rs
@@ -0,0 +1,632 @@
+//! Text output of on-disk structures that several commands print, see
+//! `kernel-shared/print-tree.c`.
+
+use std::io::{self, Write};
+
+use btrfs_rs::disk::consts::{
+    block_group, compat_ro, header_flag, incompat, limits, magic, objectid, super_flag,
+};
+use btrfs_rs::disk::{csum, Chunk, DiskKey, KeyType, RootBackup, Stripe, SuperBlock};
+use zerocopy::{FromBytes, IntoBytes};
+
+use crate::messages::error_flushing;
+use crate::util::uuid_unparse;
+
+fn qgroup_subvolid(qgroupid: u64) -> u64 {
+    qgroupid & ((1 << btrfs_rs::disk::consts::qgroup::LEVEL_SHIFT) - 1)
+}
+
+fn key_type_name(key_type: KeyType) -> Option<&'static str> {
+    Some(match key_type {
+        KeyType::INODE_ITEM => "INODE_ITEM",
+        KeyType::INODE_REF => "INODE_REF",
+        KeyType::INODE_EXTREF => "INODE_EXTREF",
+        KeyType::DIR_ITEM => "DIR_ITEM",
+        KeyType::DIR_INDEX => "DIR_INDEX",
+        KeyType::DIR_LOG_ITEM => "DIR_LOG_ITEM",
+        KeyType::DIR_LOG_INDEX => "DIR_LOG_INDEX",
+        KeyType::XATTR_ITEM => "XATTR_ITEM",
+        KeyType::FSCRYPT_INODE_CTX => "FSCRYPT_INODE_CTX",
+        KeyType::FSCRYPT_CTX => "FSCRYPT_CTX",
+        KeyType::VERITY_DESC_ITEM => "VERITY_DESC_ITEM",
+        KeyType::VERITY_MERKLE_ITEM => "VERITY_MERKLE_ITEM",
+        KeyType::ORPHAN_ITEM => "ORPHAN_ITEM",
+        KeyType::ROOT_ITEM => "ROOT_ITEM",
+        KeyType::ROOT_REF => "ROOT_REF",
+        KeyType::ROOT_BACKREF => "ROOT_BACKREF",
+        KeyType::EXTENT_ITEM => "EXTENT_ITEM",
+        KeyType::METADATA_ITEM => "METADATA_ITEM",
+        KeyType::TREE_BLOCK_REF => "TREE_BLOCK_REF",
+        KeyType::SHARED_BLOCK_REF => "SHARED_BLOCK_REF",
+        KeyType::EXTENT_DATA_REF => "EXTENT_DATA_REF",
+        KeyType::SHARED_DATA_REF => "SHARED_DATA_REF",
+        KeyType::EXTENT_REF_V0 => "EXTENT_REF_V0",
+        KeyType::EXTENT_OWNER_REF => "EXTENT_OWNER_REF",
+        KeyType::CSUM_ITEM => "CSUM_ITEM",
+        KeyType::EXTENT_CSUM => "EXTENT_CSUM",
+        KeyType::EXTENT_DATA => "EXTENT_DATA",
+        KeyType::BLOCK_GROUP_ITEM => "BLOCK_GROUP_ITEM",
+        KeyType::FREE_SPACE_INFO => "FREE_SPACE_INFO",
+        KeyType::FREE_SPACE_EXTENT => "FREE_SPACE_EXTENT",
+        KeyType::FREE_SPACE_BITMAP => "FREE_SPACE_BITMAP",
+        KeyType::CHUNK_ITEM => "CHUNK_ITEM",
+        KeyType::DEV_ITEM => "DEV_ITEM",
+        KeyType::DEV_EXTENT => "DEV_EXTENT",
+        KeyType::TEMPORARY_ITEM => "TEMPORARY_ITEM",
+        KeyType::DEV_REPLACE => "DEV_REPLACE",
+        KeyType::STRING_ITEM => "STRING_ITEM",
+        KeyType::QGROUP_STATUS => "QGROUP_STATUS",
+        KeyType::QGROUP_RELATION => "QGROUP_RELATION",
+        KeyType::QGROUP_INFO => "QGROUP_INFO",
+        KeyType::QGROUP_LIMIT => "QGROUP_LIMIT",
+        KeyType::PERSISTENT_ITEM => "PERSISTENT_ITEM",
+        KeyType::UUID_KEY_SUBVOL => "UUID_KEY_SUBVOL",
+        KeyType::UUID_KEY_RECEIVED_SUBVOL => "UUID_KEY_RECEIVED_SUBVOL",
+        KeyType::RAID_STRIPE => "RAID_STRIPE",
+        KeyType::IDENTITY_REMAP => "IDENTITY_REMAP",
+        KeyType::REMAP => "REMAP",
+        KeyType::REMAP_BACKREF => "REMAP_BACKREF",
+        _ => return None,
+    })
+}
+
+fn key_type_string(objectid: u64, key_type: KeyType) -> String {
+    if key_type.0 == 0 && objectid == btrfs_rs::disk::consts::objectid::FREE_SPACE {
+        return "UNTYPED".to_string();
+    }
+    match key_type_name(key_type) {
+        Some(name) => name.to_string(),
+        None => format!("UNKNOWN.{}", key_type.0),
+    }
+}
+
+fn objectid_string(id: u64, key_type: KeyType) -> String {
+    match key_type {
+        KeyType::PERSISTENT_ITEM => {
+            return if id == objectid::DEV_STATS {
+                "DEV_STATS".to_string()
+            } else {
+                id.to_string()
+            };
+        }
+        KeyType::DEV_EXTENT => return id.to_string(),
+        KeyType::QGROUP_RELATION => {
+            return format!(
+                "{}/{}",
+                btrfs_rs::disk::qgroup_level(id),
+                qgroup_subvolid(id)
+            );
+        }
+        KeyType::UUID_KEY_SUBVOL | KeyType::UUID_KEY_RECEIVED_SUBVOL => {
+            return format!("0x{id:016x}");
+        }
+        _ => {}
+    }
+
+    let name = match id {
+        // Same value as DEV_ITEMS, told apart by the key type
+        objectid::ROOT_TREE if key_type == KeyType::DEV_ITEM => "DEV_ITEMS",
+        objectid::ROOT_TREE => "ROOT_TREE",
+        objectid::EXTENT_TREE => "EXTENT_TREE",
+        objectid::CHUNK_TREE => "CHUNK_TREE",
+        objectid::DEV_TREE => "DEV_TREE",
+        objectid::FS_TREE => "FS_TREE",
+        objectid::ROOT_TREE_DIR => "ROOT_TREE_DIR",
+        objectid::CSUM_TREE => "CSUM_TREE",
+        objectid::BALANCE => "BALANCE",
+        objectid::ORPHAN => "ORPHAN",
+        objectid::TREE_LOG => "TREE_LOG",
+        objectid::TREE_LOG_FIXUP => "LOG_FIXUP",
+        objectid::TREE_RELOC => "TREE_RELOC",
+        objectid::DATA_RELOC_TREE => "DATA_RELOC_TREE",
+        objectid::EXTENT_CSUM => "EXTENT_CSUM",
+        objectid::FREE_SPACE => "FREE_SPACE",
+        objectid::FREE_INO => "FREE_INO",
+        objectid::QUOTA_TREE => "QUOTA_TREE",
+        objectid::UUID_TREE => "UUID_TREE",
+        objectid::FREE_SPACE_TREE => "FREE_SPACE_TREE",
+        objectid::MULTIPLE => "MULTIPLE",
+        objectid::BLOCK_GROUP_TREE => "BLOCK_GROUP_TREE",
+        objectid::CSUM_CHANGE => "CSUM_CHANGE",
+        objectid::RAID_STRIPE_TREE => "RAID_STRIPE_TREE",
+        objectid::REMAP_TREE => "REMAP_TREE",
+        u64::MAX => "-1",
+        objectid::FIRST_CHUNK_TREE if key_type == KeyType::CHUNK_ITEM => "FIRST_CHUNK_TREE",
+        _ => return id.to_string(),
+    };
+    name.to_string()
+}
+
+/// `btrfs_print_key()`
+pub fn print_key(out: &mut impl Write, key: &DiskKey) -> io::Result<()> {
+    let id = key.objectid.get();
+    let key_type = KeyType(key.r#type);
+    let offset = key.offset.get();
+
+    write!(
+        out,
+        "key ({} {}",
+        objectid_string(id, key_type),
+        key_type_string(id, key_type)
+    )?;
+    match key_type {
+        KeyType::QGROUP_RELATION | KeyType::QGROUP_INFO | KeyType::QGROUP_LIMIT => write!(
+            out,
+            " {}/{})",
+            btrfs_rs::disk::qgroup_level(offset),
+            qgroup_subvolid(offset)
+        ),
+        KeyType::UUID_KEY_SUBVOL | KeyType::UUID_KEY_RECEIVED_SUBVOL => {
+            write!(out, " 0x{offset:016x})")
+        }
+        // The offset is the tree id, which can be negative for a reloc tree
+        KeyType::ROOT_ITEM if id == objectid::TREE_RELOC => {
+            write!(out, " {})", objectid_string(offset, key_type))
+        }
+        KeyType::ROOT_ITEM => write!(out, " {offset})"),
+        _ if offset == u64::MAX => write!(out, " -1)"),
+        _ => write!(out, " {offset})"),
+    }
+}
+
+/// The `bg_flags_to_str()` of print-tree.c, including how it joins the names.
+fn bg_flags_to_str(flags: u64) -> String {
+    let mut ret = String::new();
+    let mut empty = true;
+
+    if flags & block_group::DATA != 0 {
+        empty = false;
+        ret.push_str("DATA");
+    }
+    for (bit, name) in [
+        (block_group::METADATA, "METADATA"),
+        (block_group::SYSTEM, "SYSTEM"),
+        (block_group::METADATA_REMAP, "METADATA_REMAP"),
+    ] {
+        if flags & bit != 0 {
+            if !empty {
+                ret.push('|');
+            }
+            ret.push_str(name);
+        }
+    }
+
+    // Name of the profile, like `btrfs_bg_type_to_raid_name()`
+    let profile = if flags & block_group::RAID10 != 0 {
+        "RAID10"
+    } else if flags & block_group::RAID1 != 0 {
+        "RAID1"
+    } else if flags & block_group::RAID1C3 != 0 {
+        "RAID1C3"
+    } else if flags & block_group::RAID1C4 != 0 {
+        "RAID1C4"
+    } else if flags & block_group::DUP != 0 {
+        "DUP"
+    } else if flags & block_group::RAID0 != 0 {
+        "RAID0"
+    } else if flags & block_group::RAID5 != 0 {
+        "RAID5"
+    } else if flags & block_group::RAID6 != 0 {
+        "RAID6"
+    } else {
+        "single"
+    };
+    if !profile.starts_with("SINGLE") {
+        ret.push('|');
+        ret.push_str(profile);
+    }
+    ret
+}
+
+/// `btrfs_chunk_item_size()`
+pub fn chunk_item_size(num_stripes: usize) -> usize {
+    size_of::<Chunk>() + size_of::<Stripe>() * num_stripes
+}
+
+/// The chunk and its stripes, if the whole item is in `data`.
+fn parse_chunk_item(data: &[u8]) -> Option<(&Chunk, &[Stripe])> {
+    let (chunk, rest) = Chunk::ref_from_prefix(data).ok()?;
+    let num_stripes = usize::from(chunk.num_stripes.get());
+    if num_stripes == 0 {
+        return None;
+    }
+    let (stripes, _) = <[Stripe]>::ref_from_prefix_with_elems(rest, num_stripes).ok()?;
+    Some((chunk, stripes))
+}
+
+fn print_stripe(out: &mut impl Write, index: usize, stripe: &Stripe) -> io::Result<()> {
+    writeln!(
+        out,
+        "\t\t\tstripe {index} devid {} offset {}",
+        stripe.devid.get(),
+        stripe.offset.get()
+    )?;
+    writeln!(out, "\t\t\tdev_uuid {}", uuid_unparse(&stripe.dev_uuid))
+}
+
+/// `print_chunk_item()`, `data` is the item payload.
+pub fn print_chunk_item(out: &mut impl Write, data: &[u8]) -> io::Result<()> {
+    let Some((chunk, stripes)) = parse_chunk_item(data) else {
+        return writeln!(out, "\t\tchunk item invalid");
+    };
+
+    writeln!(
+        out,
+        "\t\tlength {} owner {} stripe_len {} type {}",
+        chunk.length.get(),
+        chunk.owner.get(),
+        chunk.stripe_len.get(),
+        bg_flags_to_str(chunk.r#type.get())
+    )?;
+    writeln!(
+        out,
+        "\t\tio_align {} io_width {} sector_size {}",
+        chunk.io_align.get(),
+        chunk.io_width.get(),
+        chunk.sector_size.get()
+    )?;
+    writeln!(
+        out,
+        "\t\tnum_stripes {} sub_stripes {}",
+        chunk.num_stripes.get(),
+        chunk.sub_stripes.get()
+    )?;
+    for (i, stripe) in stripes.iter().enumerate() {
+        print_stripe(out, i, stripe)?;
+    }
+    Ok(())
+}
+
+const SUPER_FLAGS: &[(u64, &str)] = &[
+    (header_flag::WRITTEN, "WRITTEN"),
+    (header_flag::RELOC, "RELOC"),
+    (super_flag::CHANGING_FSID, "CHANGING_FSID"),
+    (super_flag::CHANGING_FSID_V2, "CHANGING_FSID_V2"),
+    (super_flag::SEEDING, "SEEDING"),
+    (super_flag::METADUMP, "METADUMP"),
+    (super_flag::METADUMP_V2, "METADUMP_V2"),
+    (super_flag::CHANGING_BG_TREE, "CHANGING_BG_TREE"),
+    (super_flag::CHANGING_DATA_CSUM, "CHANGING_DATA_CSUM"),
+    (super_flag::CHANGING_META_CSUM, "CHANGING_META_CSUM"),
+];
+
+const COMPAT_RO_FLAGS: &[(u64, &str)] = &[
+    (compat_ro::FREE_SPACE_TREE, "FREE_SPACE_TREE"),
+    (compat_ro::FREE_SPACE_TREE_VALID, "FREE_SPACE_TREE_VALID"),
+    (compat_ro::VERITY, "VERITY"),
+    (compat_ro::BLOCK_GROUP_TREE, "BLOCK_GROUP_TREE"),
+];
+
+const INCOMPAT_FLAGS: &[(u64, &str)] = &[
+    (incompat::MIXED_BACKREF, "MIXED_BACKREF"),
+    (incompat::DEFAULT_SUBVOL, "DEFAULT_SUBVOL"),
+    (incompat::MIXED_GROUPS, "MIXED_GROUPS"),
+    (incompat::COMPRESS_LZO, "COMPRESS_LZO"),
+    (incompat::COMPRESS_ZSTD, "COMPRESS_ZSTD"),
+    (incompat::BIG_METADATA, "BIG_METADATA"),
+    (incompat::EXTENDED_IREF, "EXTENDED_IREF"),
+    (incompat::RAID56, "RAID56"),
+    (incompat::SKINNY_METADATA, "SKINNY_METADATA"),
+    (incompat::NO_HOLES, "NO_HOLES"),
+    (incompat::METADATA_UUID, "METADATA_UUID"),
+    (incompat::RAID1C34, "RAID1C34"),
+    (incompat::ZONED, "ZONED"),
+    (incompat::EXTENT_TREE_V2, "EXTENT_TREE_V2"),
+    (incompat::RAID_STRIPE_TREE, "RAID_STRIPE_TREE"),
+    (incompat::SIMPLE_QUOTA, "SIMPLE_QUOTA"),
+    (incompat::REMAP_TREE, "REMAP_TREE"),
+];
+
+fn print_readable_flag(out: &mut impl Write, flag: u64, names: &[(u64, &str)]) -> io::Result<()> {
+    if flag == 0 {
+        return Ok(());
+    }
+    let mut supported = 0;
+    for (bit, _) in names {
+        supported |= bit;
+    }
+
+    write!(out, "\t\t\t( ")?;
+    let mut first = true;
+    for (bit, name) in names {
+        if flag & bit != 0 {
+            if !first {
+                write!(out, "|\n\t\t\t  ")?;
+            }
+            write!(out, "{name} ")?;
+            first = false;
+        }
+    }
+    let unknown = flag & !supported;
+    if unknown != 0 {
+        if !first {
+            write!(out, "|\n\t\t\t  ")?;
+        }
+        write!(out, "unknown flag: 0x{unknown:x} ")?;
+    }
+    writeln!(out, ")")
+}
+
+fn sys_array_too_short(out: &mut impl Write, len: usize, offset: usize) {
+    error_flushing(
+        out,
+        format!("sys_array too short to read {len} bytes at offset {offset}"),
+    );
+}
+
+fn print_sys_chunk_array(out: &mut impl Write, sb: &SuperBlock) -> io::Result<()> {
+    let array_size = sb.sys_chunk_array_size.get() as usize;
+    if array_size > limits::SYSTEM_CHUNK_ARRAY_SIZE {
+        error_flushing(
+            out,
+            format!(
+                "sys_array_size {array_size} shouldn't exceed {} bytes",
+                limits::SYSTEM_CHUNK_ARRAY_SIZE
+            ),
+        );
+        return Ok(());
+    }
+    let array = &sb.sys_chunk_array[..array_size];
+
+    let mut cur_offset = 0;
+    let mut item = 0;
+    while cur_offset < array_size {
+        let Ok((key, _)) = DiskKey::ref_from_prefix(&array[cur_offset..]) else {
+            sys_array_too_short(out, size_of::<DiskKey>(), cur_offset);
+            return Ok(());
+        };
+        cur_offset += size_of::<DiskKey>();
+
+        write!(out, "\titem {item} ")?;
+        print_key(out, key)?;
+        writeln!(out)?;
+
+        if KeyType(key.r#type) != KeyType::CHUNK_ITEM {
+            error_flushing(
+                out,
+                format!(
+                    "unexpected item type {} in sys_array at offset {cur_offset}",
+                    key.r#type
+                ),
+            );
+            break;
+        }
+
+        // At least one chunk with one stripe must be present
+        let Ok((chunk, _)) = Chunk::ref_from_prefix(&array[cur_offset..]) else {
+            sys_array_too_short(out, chunk_item_size(1), cur_offset);
+            return Ok(());
+        };
+        let num_stripes = chunk.num_stripes.get() as usize;
+        if num_stripes == 0 {
+            error_flushing(
+                out,
+                format!(
+                    "invalid number of stripes {num_stripes} in sys_array at offset {cur_offset}"
+                ),
+            );
+            break;
+        }
+        let len = chunk_item_size(num_stripes);
+        if cur_offset + len > array_size {
+            sys_array_too_short(out, len, cur_offset);
+            return Ok(());
+        }
+        print_chunk_item(out, &array[cur_offset..cur_offset + len])?;
+        cur_offset += len;
+        item += 1;
+    }
+    Ok(())
+}
+
+fn print_root_backup(
+    out: &mut impl Write,
+    backup: &RootBackup,
+    extent_tree_v2: bool,
+) -> io::Result<()> {
+    let extent_tree_str = if extent_tree_v2 {
+        "backup_block_group_root"
+    } else {
+        "backup_extent_root"
+    };
+
+    writeln!(
+        out,
+        "\t\tbackup_tree_root:\t{}\tgen: {}\tlevel: {}",
+        backup.tree_root.get(),
+        backup.tree_root_gen.get(),
+        backup.tree_root_level
+    )?;
+    writeln!(
+        out,
+        "\t\tbackup_chunk_root:\t{}\tgen: {}\tlevel: {}",
+        backup.chunk_root.get(),
+        backup.chunk_root_gen.get(),
+        backup.chunk_root_level
+    )?;
+    writeln!(
+        out,
+        "\t\t{extent_tree_str}:\t{}\tgen: {}\tlevel: {}",
+        backup.extent_root.get(),
+        backup.extent_root_gen.get(),
+        backup.extent_root_level
+    )?;
+    writeln!(
+        out,
+        "\t\tbackup_fs_root:\t\t{}\tgen: {}\tlevel: {}",
+        backup.fs_root.get(),
+        backup.fs_root_gen.get(),
+        backup.fs_root_level
+    )?;
+    writeln!(
+        out,
+        "\t\tbackup_dev_root:\t{}\tgen: {}\tlevel: {}",
+        backup.dev_root.get(),
+        backup.dev_root_gen.get(),
+        backup.dev_root_level
+    )?;
+    writeln!(
+        out,
+        "\t\tcsum_root:\t{}\tgen: {}\tlevel: {}",
+        backup.csum_root.get(),
+        backup.csum_root_gen.get(),
+        backup.csum_root_level
+    )?;
+    writeln!(out, "\t\tbackup_total_bytes:\t{}", backup.total_bytes.get())?;
+    writeln!(out, "\t\tbackup_bytes_used:\t{}", backup.bytes_used.get())?;
+    writeln!(out, "\t\tbackup_num_devices:\t{}", backup.num_devices.get())?;
+    writeln!(out)
+}
+
+fn print_backup_roots(out: &mut impl Write, sb: &SuperBlock) -> io::Result<()> {
+    let extent_tree_v2 = sb.incompat_flags.get() & incompat::EXTENT_TREE_V2 != 0;
+
+    for (i, backup) in sb.super_roots.iter().enumerate() {
+        let empty = backup.tree_root.get() == 0 && backup.tree_root_gen.get() == 0;
+        if !empty {
+            writeln!(out, "\tbackup {i}:")?;
+            print_root_backup(out, backup, extent_tree_v2)?;
+        }
+    }
+    Ok(())
+}
+
+/// Printable ASCII is shown as is, everything else as '.'
+fn printable(byte: u8) -> char {
+    if (0x20..0x7f).contains(&byte) {
+        byte as char
+    } else {
+        '.'
+    }
+}
+
+/// `btrfs_print_superblock()`
+pub fn print_superblock(out: &mut impl Write, sb: &SuperBlock, full: bool) -> io::Result<()> {
+    let metadata_uuid_present = sb.incompat_flags.get() & incompat::METADATA_UUID != 0;
+
+    let csum_type = sb.csum_type.get();
+    write!(out, "csum_type\t\t{csum_type} (")?;
+    let csum_size = match csum::info(csum_type) {
+        Some(info) => {
+            write!(out, "{}", info.name)?;
+            info.size
+        }
+        None => {
+            write!(out, "INVALID")?;
+            limits::CSUM_SIZE
+        }
+    };
+    writeln!(out, ")")?;
+    writeln!(out, "csum_size\t\t{csum_size}")?;
+
+    write!(out, "csum\t\t\t0x")?;
+    for byte in &sb.csum[..csum_size] {
+        write!(out, "{byte:02x}")?;
+    }
+    match csum::compute(csum_type, &sb.as_bytes()[limits::CSUM_SIZE..]) {
+        None => writeln!(out, " [UNKNOWN CSUM TYPE OR SIZE]")?,
+        Some(csum) if csum[..csum_size] == sb.csum[..csum_size] => writeln!(out, " [match]")?,
+        Some(_) => writeln!(out, " [DON'T MATCH]")?,
+    }
+
+    writeln!(out, "bytenr\t\t\t{}", sb.bytenr.get())?;
+    writeln!(out, "flags\t\t\t0x{:x}", sb.flags.get())?;
+    print_readable_flag(out, sb.flags.get(), SUPER_FLAGS)?;
+
+    write!(out, "magic\t\t\t")?;
+    for byte in sb.magic.as_bytes() {
+        write!(out, "{}", printable(*byte))?;
+    }
+    if sb.magic.get() == magic::BTRFS {
+        writeln!(out, " [match]")?;
+    } else {
+        writeln!(out, " [DON'T MATCH]")?;
+    }
+
+    writeln!(out, "fsid\t\t\t{}", uuid_unparse(&sb.fsid))?;
+    writeln!(out, "metadata_uuid\t\t{}", uuid_unparse(&sb.metadata_uuid))?;
+
+    write!(out, "label\t\t\t")?;
+    for &byte in &sb.label {
+        if byte == 0 {
+            break;
+        }
+        write!(out, "{}", printable(byte))?;
+    }
+    writeln!(out)?;
+
+    writeln!(out, "generation\t\t{}", sb.generation.get())?;
+    writeln!(out, "root\t\t\t{}", sb.root.get())?;
+    writeln!(out, "sys_array_size\t\t{}", sb.sys_chunk_array_size.get())?;
+    writeln!(
+        out,
+        "chunk_root_generation\t{}",
+        sb.chunk_root_generation.get()
+    )?;
+    writeln!(out, "root_level\t\t{}", sb.root_level)?;
+    writeln!(out, "chunk_root\t\t{}", sb.chunk_root.get())?;
+    writeln!(out, "chunk_root_level\t{}", sb.chunk_root_level)?;
+    writeln!(out, "log_root\t\t{}", sb.log_root.get())?;
+    writeln!(
+        out,
+        "log_root_transid (deprecated)\t{}",
+        sb.__unused_log_root_transid.get()
+    )?;
+    writeln!(out, "log_root_level\t\t{}", sb.log_root_level)?;
+    writeln!(out, "total_bytes\t\t{}", sb.total_bytes.get())?;
+    writeln!(out, "bytes_used\t\t{}", sb.bytes_used.get())?;
+    writeln!(out, "sectorsize\t\t{}", sb.sectorsize.get())?;
+    writeln!(out, "nodesize\t\t{}", sb.nodesize.get())?;
+    writeln!(out, "leafsize (deprecated)\t{}", sb.__unused_leafsize.get())?;
+    writeln!(out, "stripesize\t\t{}", sb.stripesize.get())?;
+    writeln!(out, "root_dir\t\t{}", sb.root_dir_objectid.get())?;
+    writeln!(out, "num_devices\t\t{}", sb.num_devices.get())?;
+    writeln!(out, "compat_flags\t\t0x{:x}", sb.compat_flags.get())?;
+    writeln!(out, "compat_ro_flags\t\t0x{:x}", sb.compat_ro_flags.get())?;
+    print_readable_flag(out, sb.compat_ro_flags.get(), COMPAT_RO_FLAGS)?;
+    writeln!(out, "incompat_flags\t\t0x{:x}", sb.incompat_flags.get())?;
+    print_readable_flag(out, sb.incompat_flags.get(), INCOMPAT_FLAGS)?;
+    writeln!(out, "cache_generation\t{}", sb.cache_generation.get())?;
+    writeln!(
+        out,
+        "uuid_tree_generation\t{}",
+        sb.uuid_tree_generation.get()
+    )?;
+
+    let dev_item = &sb.dev_item;
+    writeln!(out, "dev_item.uuid\t\t{}", uuid_unparse(&dev_item.uuid))?;
+    let expected_fsid = if metadata_uuid_present {
+        &sb.metadata_uuid
+    } else {
+        &sb.fsid
+    };
+    writeln!(
+        out,
+        "dev_item.fsid\t\t{} {}",
+        uuid_unparse(&dev_item.fsid),
+        if dev_item.fsid == *expected_fsid {
+            "[match]"
+        } else {
+            "[DON'T MATCH]"
+        }
+    )?;
+    writeln!(out, "dev_item.type\t\t{}", dev_item.r#type.get())?;
+    writeln!(out, "dev_item.total_bytes\t{}", dev_item.total_bytes.get())?;
+    writeln!(out, "dev_item.bytes_used\t{}", dev_item.bytes_used.get())?;
+    writeln!(out, "dev_item.io_align\t{}", dev_item.io_align.get())?;
+    writeln!(out, "dev_item.io_width\t{}", dev_item.io_width.get())?;
+    writeln!(out, "dev_item.sector_size\t{}", dev_item.sector_size.get())?;
+    writeln!(out, "dev_item.devid\t\t{}", dev_item.devid.get())?;
+    writeln!(out, "dev_item.dev_group\t{}", dev_item.dev_group.get())?;
+    writeln!(out, "dev_item.seek_speed\t{}", dev_item.seek_speed)?;
+    writeln!(out, "dev_item.bandwidth\t{}", dev_item.bandwidth)?;
+    writeln!(out, "dev_item.generation\t{}", dev_item.generation.get())?;
+
+    if full {
+        writeln!(out, "sys_chunk_array[{}]:", limits::SYSTEM_CHUNK_ARRAY_SIZE)?;
+        print_sys_chunk_array(out, sb)?;
+        writeln!(out, "backup_roots[{}]:", limits::NUM_BACKUP_ROOTS)?;
+        print_backup_roots(out, sb)?;
+    }
+    Ok(())
+}
diff --git a/rust/src/sizes.rs b/rust/src/sizes.rs
index af4d44cbf5f5..eb7aeea7bd3c 100644
--- a/rust/src/sizes.rs
+++ b/rust/src/sizes.rs
@@ -11,4 +11,7 @@ pub const SZ_64K: usize = 64 * 1024;
 pub const SZ_1M: usize = 1024 * 1024;
 pub const SZ_2M: usize = 2 * 1024 * 1024;
 pub const SZ_4M: usize = 4 * 1024 * 1024;
+pub const SZ_64M: usize = 64 * 1024 * 1024;
 pub const SZ_1G: usize = 1024 * 1024 * 1024;
+
+pub const SZ_256G: u64 = 256 * 1024 * 1024 * 1024;
diff --git a/rust/src/util.rs b/rust/src/util.rs
new file mode 100644
index 000000000000..0b59ccfa68b2
--- /dev/null
+++ b/rust/src/util.rs
@@ -0,0 +1,11 @@
+/// Like `uuid_unparse()`: lower case, hyphenated.
+pub fn uuid_unparse(uuid: &[u8; 16]) -> String {
+    let mut s = String::with_capacity(36);
+    for (i, byte) in uuid.iter().enumerate() {
+        if matches!(i, 4 | 6 | 8 | 10) {
+            s.push('-');
+        }
+        s.push_str(&format!("{byte:02x}"));
+    }
+    s
+}
diff --git a/rust/tests/parse.rs b/rust/tests/parse.rs
index 28dc77695ca6..4b37714cf8f5 100644
--- a/rust/tests/parse.rs
+++ b/rust/tests/parse.rs
@@ -1,4 +1,4 @@
-use btrfs_rs::disk::consts::{magic, objectid};
+use btrfs_rs::disk::consts::{magic, objectid, super_offset, SUPER_INFO_OFFSET};
 use btrfs_rs::disk::{
     DiskBalanceArgs, DiskKey, Header, Key, KeyType, RootItem, SuperBlock, LEGACY_ROOT_ITEM_SIZE,
 };
@@ -80,3 +80,10 @@ fn balance_args_union_views() {
     let bytes = args.as_bytes();
     assert_eq!(&bytes[8..16], &[5, 0, 0, 0, 9, 0, 0, 0]);
 }
+
+#[test]
+fn superblock_copy_offsets() {
+    assert_eq!(super_offset(0), SUPER_INFO_OFFSET);
+    assert_eq!(super_offset(1), SZ_64M as u64);
+    assert_eq!(super_offset(2), SZ_256G);
+}
-- 
2.56.1

