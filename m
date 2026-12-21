Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797842843;
	b=gBnFyTNlZs0u4SnyIARJ6MpvklNdKV/4s8uNYYxhrTxNuRLhbugwCtDaLV3sn8OyT3Es
	 hBR4A+ipb6Yw/ZGdQfbyhgj13rAnMnilGcipSzVQr9+k0K2SmyUfNlXjVJKClTmsLYiPM
	 BjwfWbIt6trkqtBmu51wh87Cj7VSLvWNFe3s1krPG1cw2ltLiPEwkKLjboRmOqvuWoYLR
	 GWxjCU8dYAZXrr16z1tKNyrOtyfCGFxl4tvGNh7q6YF6BWy2z94O/M+6s3OjFrmcoEetq
	 5CZCmcXw4yEAqFSH3acvEX6MPGbH8moM/tGQTzGjNJh2yMbDlUPTjbhNM8KsPzkepzA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797842843;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=QFfr5YOyAupUF73pEl2jhMYHRdwk6f63XiwzubhXI+U=;
	b=w+1rHKotx7crPs+8P9fZXqyEz6pPKyDg49lElDv+ocjYrvpj8vSskxnAE1zak5bYzVuE
	 WD3OihJ0+GRvXrC+8gF93+g7KEOsW3HR15oRcRejzgonuraHkhlBxJB7RqoSWIFYgBu3L
	 H4Ei/ZNeOgDLMROKMwFSMprjPtKGPQ6aMxvlUjaEmIyobDifOJiqIYmYTh5vLzLPNI+7J
	 KmWCtxW5ia9c7jQwPinjl2IgUHwKqZ+oEMl/8rnwHSrUXCJpujkv32W5tyBNo8EUo6JfW
	 nhEoylpblg5hQAlKDcMIktapDYXOcnsUHavbCEed3OXZO8HNJlX5laN4QQQBnINA+cg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iCx0PTHi;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83FD3606A33A;
	Mon, 21 Dec 2026 08:47:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iCx0PTHi
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797842843;
	b=PL8PBl4Xjfr9k65eY7FL+4+I49B6tgJp44Oyx/iLqQ4IiFfcDNmddlnJbVtH4MlYn8LE
	 vcrZw+2xX7+gqNs2YXbvNdjdvW7XOm/EW2kCRiAnhJaQ7PDe0Kvrhbr8W20FmeRRJ+TXh
	 yFZV+CshanpsR6sUJwscKOehGY14ugLvfFGSJQFlbDRlC+EfhS3J0el8evnVpJf3XyF/J
	 wewhTdqdIpNH+ko7F2VqkzvA+r3j3LKXr8Yj8GHWJ3hZBW2xvxW36apJqfm9xFh4a5PvD
	 KjWsBGKZrqAKoQNaES55fq83UuUWNwy+ioBNZIvPli5jb7GjOLCB2SeUg//9kCvEG7Q==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797842843;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=QFfr5YOyAupUF73pEl2jhMYHRdwk6f63XiwzubhXI+U=;
	b=NcC8/3LKtl3pmMTcqz/t7ye1QmSOgaj6XI+Okn7D+BeP9L1VkcH492yqvxg66S7wjnTW
	 qTyW7Yyw6YJepz0fha8EIou8l1nK9OzXgbLKY0Nroj3gtUk5IaJAatwgbMs6D62kzZikH
	 TGyXO1QueRK+0NgtNaDrb574R5DlN6aJ0ktpLHzgEud1zFA2FHzLM37YOwu8lWUWWfNSW
	 YwyZ1qt9ZbEc1Yp2Gen0SBDqhJmAWzXFzMFag2CCwmZ+LO85rxqC+UGj0Fkat3rAovGir
	 EmR9c3uLhcEP7WKtzQTuhPNU9z1En+14ttj7EH0dnCKWsMTJ17P55Frll5G1vjspQ8A==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id B61EA1F000D9;
	Mon, 21 Dec 2026 08:47:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797842843;
	bh=QFfr5YOyAupUF73pEl2jhMYHRdwk6f63XiwzubhXI+U=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=iCx0PTHiB7MjsxSNPBgf0q+zAVQCm56jIzYzuYbELxnHUW9oYeBABk76e/QmaD3vj
	 ZQmf6R+R9DcLon1bgjV7DTeMaM2ZWN6lufACrqIXNjSB0SrwRSB7ys5uIWEKsBftjV
	 OXmRgnXyrIlaFDATLCQynj5xpWoh973FHBqF4zTcibKicrQLromYXwqV9LXb3aOaCJ
	 tGo6iniTMNltN2ZN5wDO3xBVVwRVfEPgyFL8uhpR0Ev2cio+8MtFiIGMARmY4NzmAf
	 Zwk7bRRjR2kf0UJ2jHX3V1Ch+9zFLdVE2pxvk6RUdiVka85rMR68ye5oDD7SClx0J/
	 Tl12SwYZ9oqcQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 4757156109;
	Mon, 21 Dec 2026 08:47:22 +0000 (UTC)
From: Ernest Borowski via B4 Relay <devnull+ernest.borowski.git.proton.me@kernel.org>
Subject: [PATCH v6 0/4] fstests: tests for btrfs truncate, nbytes and COW
 direct write fixes
Date: Mon, 21 Dec 2026 09:47:20 +0100
Message-Id: <20261221-btrfs-dio-cow-rewrite-v6-0-00f4ae09f255@proton.me>
X-Mailing-List: linux-btrfs@vger.kernel.org
List-Id: <linux-btrfs.vger.kernel.org>
List-Post: <mailto:linux-btrfs@vger.kernel.org>
List-Help: <mailto:linux-btrfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-btrfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-btrfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-btrfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/4XOzU4DIRSG4VtpWHuU3xl05X0YFwwcOpgIDeC0p
 pl7F+pmUjNx+ZHDk/dKCuaAhbwcriTjEkpIsY3h4UDsbOIRIbi2Cad8YJxKmGr2BVxIYNMZMp5
 zqAheC02fUbNRIGl/Txl9uNzct/ffXb6mD7S1Y/1iMgVhyibauT+lHI4hPvmUIeKl9os5lJry9
 y1tYV36r2JhwGAS1lExOPRMv55yqik+fiLpFQvfKsOewoECtV4OIyqjpbpXxFbRe4poCnfCjM5
 zZsSfFrlRmNpTZFO8NFwZIS1Hf6+ojcLZnqJ6i2SUjn70LWerrOv6A4/jGqIGAgAA
X-Change-ID: 20261204-btrfs-dio-cow-rewrite-f83809e8173e
To: fstests@vger.kernel.org
Cc: linux-btrfs@vger.kernel.org, Zorro Lang <zlang@kernel.org>, 
 Anand Jain <asj@kernel.org>, Filipe Manana <fdmanana@suse.com>, 
 Ernest Borowski <ernest.borowski.git@proton.me>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=2306;
 i=ernest.borowski.git@proton.me; s=default; h=from:subject:message-id;
 bh=GG7toNryG72vB0JB6TNDOQo84xxcHTCf7GwPJoH+Cno=;
 b=owGbwMvMwCVWzJ65uCpJ5D/jabUkhmyN5zPdAj4tXPTppGGz9iIX21IdSdUUu+aUPgPTXXPnl
 l5qvrSxo5SFQYyLQVZMkaXj/40Qn5Bvn5bFafXBzGFlAhnCwMUpABOZZsnIsKlHVkvbano5q9Ca
 Wbc4zM++/Lvj3IvDC14FPhGeyP3g+zZGhnu8v8omHzwk79m8dj836+a7i1t4g6wOHV0iWXFOQOn
 ZKgYA
X-Developer-Key: i=ernest.borowski.git@proton.me; a=openpgp;
 fpr=88FFD8544C54F6F2A65E2A8E730769A37A6214FF
X-Endpoint-Received: by B4 Relay for ernest.borowski.git@proton.me/default
 with auth_id=1589
X-Original-From: Ernest Borowski <ernest.borowski.git@proton.me>
Reply-To: ernest.borowski.git@proton.me

Tests for four btrfs patches:

  btrfs/366    a direct IO rewrite of a fragmented file is not split at
               the old extent boundaries [1], in btrfs for-next
  generic/819  reflinking a range that starts with a hole keeps the
               right block count [2]
  btrfs/368    a truncate near the qgroup limit followed by a write past
               EOF keeps the right block count [3]
  btrfs/369    a truncate of a compressed inline extent that fails at
               the qgroup limit keeps the old size and data [3]

Each test fails without its patch and passes with it, with 16K and 64K
nodes. generic/819 also passes on XFS. The _fixed_by_kernel_commit
hashes will be filled in once the patches are merged.

[1] https://patch.msgid.link/20261209-btrfs-cow-dio-extent-split-v6-0-8204ecc8509a@proton.me
[2] https://patch.msgid.link/20261208-btrfs-replace-extents-nbytes-v4-1-97d44bb7ceb1@proton.me
[3] https://patch.msgid.link/20261221-btrfs-truncate-qgroup-v7-0-5e1459bbf026@proton.me

---
Changes in v6:
- btrfs/368: write the block at the new EOF with one write call. With
  64K blocks, xfs_io split it into several.
- btrfs/369: correct the comment on which kernels fail it.
- The other tests are unchanged.
- Link to v5: https://patch.msgid.link/20261221-btrfs-dio-cow-rewrite-v5-0-241007f7ff21@proton.me

---
Ernest Borowski (4):
      btrfs: test that a direct IO rewrite does not keep old extent boundaries
      generic: test that a reflink starting with a hole keeps the block count
      btrfs: test a shrinking truncate close to the qgroup limit
      btrfs: test a failed truncate of a compressed inline extent

 tests/btrfs/366       | 119 ++++++++++++++++++++++++++++++++++++++++++++++++++
 tests/btrfs/366.out   |   9 ++++
 tests/btrfs/368       |  72 ++++++++++++++++++++++++++++++
 tests/btrfs/368.out   |   2 +
 tests/btrfs/369       | 111 ++++++++++++++++++++++++++++++++++++++++++++++
 tests/btrfs/369.out   |   2 +
 tests/generic/819     |  62 ++++++++++++++++++++++++++
 tests/generic/819.out |   3 ++
 8 files changed, 380 insertions(+)
---
base-commit: 51346b3cce8c5a8b60b1ad890fa8773b558d0369
change-id: 20261204-btrfs-dio-cow-rewrite-f83809e8173e

Best regards,
--  
Ernest Borowski <ernest.borowski.git@proton.me>


