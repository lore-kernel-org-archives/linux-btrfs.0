Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796981898;
	b=J4e1jPKXMDuh75QiG5C9Flhj5C+X2zB1gEZvXeEs5zO668opupuz2o0bXdfRPmkg/swD
	 LCDbcCHuRT5fX0SY8TfQGjGZc9iwakWazkwAGt53IDZFPNSbLkHZQAvLijJAujgReF2hG
	 OYLxUDPREimoGEMTvVH0WFvgIQdRATJjWOgSLciNwufgUZumT34CXtTS3ZytwvTGD0Lk6
	 lzQ56MBe7TsDmBqgnr1zALvA0VdiuHikTMtmgzbyRUGjDPWzGkP9y+632HiOWa131Q4iy
	 GpgW/5R+5BkKlNnnLPRL77AMVu35M8/phoAJ6zspe46KGVlC/JhqAyR7xXu0rVzxabg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796981898;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=UUcHawNX3jntTuJdyzEeEwNV4hRmnLpjPtIlY8i2/jo=;
	b=lnmz78nlayGlAas8pRzYm80te2JFYAQCQtc4kjmzct3NrLCSKk3iAeadBdOi/vmwdoTn
	 CMSzAUZo5TpwYwtC/9GQRZGT5UjRe7vOHss8MuDpen/DlIjvVlMfehNZfBFjjsp3sN93Y
	 N5I/iI7awUIzJMLP7HL8R2QLI5e3PEbbngBfYf2b6wD4mCu6mq2WuJ7fjNODK1Wg95H+3
	 1YB4LEBntvSdshRIr9tuaoNQlWjN9L0a7zN8rlLpMr8iZ15h/yhJ9P0pev1SBXUYnCmq0
	 dBz3VfcHbVoiCCV6NmtOWmTMlnX8465MtHm5U+bzaeEE2H2jZRYUE2XtTejK2qY3Diw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MbefQUJ9;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7AF18606A327;
	Fri, 11 Dec 2026 09:38:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MbefQUJ9
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796981898;
	b=xdS7/xQfAwjCUbNbJ2PK0WSNqNJmEg8201PuM084HMiWX7UolX/iUwUp1yvoSGcGk7/X
	 rAgZCTPKz8eO8QydC4S+AcktPHuBscmuWKU6uTrD01WANVzFOM/oAGw4da8L2bsowj8+K
	 OlhD/yRBwP3+n6LQgB9f/OhrJfLkMPeaYzp8OWOOMHlJgT1wW6VXEtUixD6eD8GFECDO0
	 m8kXFZKnc0hjKCXM4C7fEvSU+mQZFWZ364vtXDWdtSkbhLiqqgcgAjRL7rHjV6rJFWU0R
	 6m/Py0/aF85DT1LiHemmC5sddd46h9faOKwLxxEhPzuz6b7QLZpLvQuPDsmYzsRAeBw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796981898;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=UUcHawNX3jntTuJdyzEeEwNV4hRmnLpjPtIlY8i2/jo=;
	b=jOVF5nF94ttYRSwgS1UInDVliHHvwiEJjh9IRYmOTcn5aTtiadEK7navJUhDJZUcxAZ6
	 y2hHCy7+Li4FTfott0weoBJebJKGiRfB+5LM11OhWbXCn047z62yCLLAopRNJKvCxelWh
	 r0hTans3viTLrFg6Xf2Nm5uNmxPHMCrjvdmH83ifK7ERYk7w7k3kvu6BXyduQ/TW8s/g/
	 H0kQ/isaY/pp0tg11zzA7jEv8V7OsowRBaNQEryyHAHgKTsAYyR3LMosmJao7/dr0KmWC
	 V91g2dPjSBmmGymehgCAmNvaXPhuDIZclecGATBdTNq9XDUn36Ea1IbO0r+CJki8sWQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id B09BF1F0092B;
	Fri, 11 Dec 2026 09:38:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796981898;
	bh=UUcHawNX3jntTuJdyzEeEwNV4hRmnLpjPtIlY8i2/jo=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=MbefQUJ9CWT9kcidIo9/uieq3C+kcWAUWX2+W7jYAdDznNlJ1ZDRigscuUMy/1Fli
	 m/TlMO69DgxPsgEmNba7b+C826Vu3R6LmGteWxpx+jBTT+4mx6MkMm+5t4DdDq7/xT
	 OZXX6AHEGbH+oR9/mchTL5elfsb6tcO/kk/+rCArH+noIZ49YLoJ3jWUp/e6TYAhnB
	 kQ28pmetlyl91sQQHupDdEdklkG5gP5eV8LgucxJC59aT7D13YJn8yniAUoAbKMztP
	 DnhplGdEpzcbWtyFQn7Z+K0jCv4G6BYi4x0ZghtFtfDlcykk3dQC6frWdguByJPUuE
	 VqYkO52t4dgLw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 465EC5275E;
	Fri, 11 Dec 2026 09:38:17 +0000 (UTC)
From: Dickson Wu via B4 Relay <devnull+dickson.wu.certik.com@kernel.org>
Subject: [PATCH 6.1.y 0/2] Two security fixes for 6.1.y
Date: Fri, 11 Dec 2026 09:32:28 +0000
Message-Id: <20261211-btrfs-alsa-61-v1-0-93d2ccb0b18c@certik.com>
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
Content-Transfer-Encoding: 8bit
X-B4-Tracking: v=1; b=H4sIACzDG2sC/1WNwQ6CMBBEf4Xs2UVasCH+CvGwLYvUkGK61WgI/
 26rJ4/zMvNmA+HoWeBcbRD56cWvIQd1qMDNFK6MfswZdKON0kqhTXESpEUIjcIT9X1n26Yj10L
 e3CNP/vX1DWBqVb/h8sPysDd2qbhK0ZIw2kjBzQUJhzGt64KFH/8+YN8/JyyxBqYAAAA=
X-Change-ID: 20261211-btrfs-alsa-61-5a884b304ac3
To: stable@vger.kernel.org
Cc: Qu Wenruo <wqu@suse.com>, David Sterba <dsterba@suse.com>, 
 linux-btrfs@vger.kernel.org, cassiogabrielcontato@gmail.com, 
 Takashi Iwai <tiwai@suse.de>, linux-sound@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796981548; l=959;
 i=dickson.wu@certik.com; s=dickson-b4; h=from:subject:message-id;
 bh=mIHk8LCEdz4Zd5nR0/mcRUoBhNPL/pNCaalYE5d20Uw=;
 b=xawQ9jYYKNoAojF1JVPlnbioV44CLglwgOFmi3E48bKlqFuVwPt5Gp4mSzx2xAn1udIhIWO8u
 bfiofa42dmwAIKPDbukHGUcIx7paKEmNB0odOPVJTzSyilfbrbd5mEt
X-Developer-Key: i=dickson.wu@certik.com; a=ed25519;
 pk=fxH7FS4FdojeJSGLJzgKdfO51Rvr4EW30yinj2mc1vg=
X-Endpoint-Received: by B4 Relay for dickson.wu@certik.com/dickson-b4 with
 auth_id=1647
X-Original-From: Dickson Wu <dickson.wu@certik.com>
Reply-To: dickson.wu@certik.com

Two fixes that 6.6.y and newer already carry, both adapted to
6.1.y. Each patch notes the difference and the tests that ran on
v6.1.194.

1. btrfs: ensure no dirty metadata is written back for an fs with
   errors (CVE-2025-40303)
2. ALSA: pcm: oss: Fix setup list UAF on proc write error

The backport and the test runs were prepared with AI coding tools
(OpenAI Codex agents, with review by Claude). I went over the result
before signing off.

---
Cássio Gabriel (1):
      ALSA: pcm: oss: Fix setup list UAF on proc write error

Qu Wenruo (1):
      btrfs: ensure no dirty metadata is written back for an fs with errors

 fs/btrfs/disk-io.c       |  9 +++++++++
 sound/core/oss/pcm_oss.c | 21 +++++++++++++--------
 2 files changed, 22 insertions(+), 8 deletions(-)
---
base-commit: 4560fa720c48d7341a248bbd0d722db71ba6b421
change-id: 20261211-btrfs-alsa-61-5a884b304ac3

Best regards,
--  
Dickson Wu <dickson.wu@certik.com>


