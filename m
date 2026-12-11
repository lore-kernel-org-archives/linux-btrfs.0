Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796969697;
	b=nbpGUwpllZ8Lcv226f7QRp5kF0Yo/+zJfRR7G5pjXu7+ZpydsBe8eGv3JwrBFy0JjjDj
	 ShrmqOuXSsO6/N53h+o6KAP6WIlK6UkfPB4O3G9K7WQX0QZcppfWj4d/xMXHS8hnlEbon
	 bJmxvSvvA2h5Ix9pDKhixW8AtUsCfaaExKVJeNTco11ykNiijRFcOazuO05cx+ESzpRXG
	 31W47VCH0Ru2xEPzqVUS0lBgjWE4jnB4KJ2ecCkn3XpCVALb2XLTZUSmneolvWq1+AqO4
	 yv8sKpRARh9Kjqh6+e2AOBOIPseYtKCqGO3XO+ZA0rgu4hmPDSka6SphsZoFbldJ42w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796969697;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=R/POTYe8xjTn1sVfxrZMLdz/NpJDysHKyVTKARbc8DQ=;
	b=D0Zlx0I81FijumOpUFbnCIvqiNGH40LfvQwHEi17BnTJFilcSc2c0QmUdMPTsqAWERai
	 KDVJxwecKIYKg+wWfVmWfUkbyfFCeryqhpRQL1taoH+29LSBudVJVghj5H+wgAeBsljdt
	 FsEhPEadlH1xD9LCBNehOYdiJ2MYYjqo4jr75RWU5sfz4twxDjbZRpzhVAw6rxnwm95hI
	 wgUeTAnnSDrkRhpUN9l5yHzrhQW1qIxuTfs/vR8XsLalhSq3ASSOiOHlGXtSp7WLo6DTX
	 ID0y+RgttwUEuHsQWBgGCaA44nrRtRzyLrQdrdDdvLM49gIGy7ExDHaJ3YZaINXz9RQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TCwMoAhy;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91628606A687;
	Fri, 11 Dec 2026 06:14:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TCwMoAhy
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796969697;
	b=2YTlevJwdrir/klDSgkJRQN7C/uh8VxcYJEgsPPnuK7tYr90I7kZNDHYyY2dJ7ObxJ03
	 sootliMX7qTATRzfjjIYzL3FhRcGk5RDxsUfD5kxM3Uarlf5pHBEYwBXzzcHIRUrZifYT
	 xSTvUvdFRLXkoxJdVhtTqThaAXf65+uUPB+emnctnz5ldUWCLJ7N1UxgwwNF52DB5MIvq
	 kKuahVXEXRSzwGaP8IU6dbtrUi06b8assem8lEui+AwkOVON0QXJWbxLQ0DnPB082Vkys
	 d7Y4WnpaA8MfDVaJu+8UskvY/0t/HcSphq8pyFiYVGR2+g9m7W+7cV+oogdG+itYdKg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796969697;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=R/POTYe8xjTn1sVfxrZMLdz/NpJDysHKyVTKARbc8DQ=;
	b=uHk8pdpDuUbv//uzrod9JIUPgJe9TmQ20dWedMNh8fyGUsgnSBRtYcGoRKrpiVm91/0b
	 PFdCQe1f8LQlXQFnbR0+aztzO2VzbYxse8UgC2wdDR7LAph4AOltM2+7q0es9qdRqpbcc
	 lg+4W+EYr09ieDh0CloVfIyDR2VokpVzFouMydo85ZyJmJMw6p9HxnT483eyKs+/HP4PS
	 DflAQd4nWi7Ke9f6RHJn3NlT1wMNRXN7xGQepjRAKm/vSYAfKjem4MbEpo0VgRtyhsjpS
	 Zck3KCsKOmhcLlIGFPbyuAG+TdrgsUZBM3n8GLuZ95N9fTuDkn3Tnmv8+JKguo6dajw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id E1E861F00A04;
	Fri, 11 Dec 2026 06:14:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796969697;
	bh=R/POTYe8xjTn1sVfxrZMLdz/NpJDysHKyVTKARbc8DQ=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=TCwMoAhykkgMOYX/UU2bNK9MFRhASJ61TmphF11WAqjQS8tdGEzX+yieSBNeo9RIu
	 zyqZCU3yEtw5KaFFONipSVnONhwtDK6uViIy6tdsWB3Omz7tkNWa61FAU1pne+e7Rh
	 qA1uLgFAOx+uXZkWHXimZznRv57/QOLeP/GMm7Xl+PCFjvs2hPHyhpsI1wmATWh2+X
	 kPtsf7DGjVBBoGDzHcH5a7CAq0jZmh4JQpDRLH6niscd/EqzgtVG/jh/r22ijo9Y6o
	 v6N73Q8C5POp/sWdYzN3Mw+kRC1ynlRZ8HTOuL4q/2WjAs8G/qGzcvplirZy0onUwF
	 zoqC3dStRKpyQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 6E48752539;
	Fri, 11 Dec 2026 06:14:56 +0000 (UTC)
From: Dickson Wu via B4 Relay <devnull+dickson.wu.certik.com@kernel.org>
Subject: [PATCH 6.1.y 0/2] Two security fixes for 6.1.y
Date: Fri, 11 Dec 2026 06:07:29 +0000
Message-Id: <20261211-btrfs-tipc-61b-v1-0-e04d65f24c25@certik.com>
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
X-B4-Tracking: v=1; b=H4sIACGTG2sC/1WNSw7CMAxEr1J5jQsOEFVcBbHIx6FBKK3igEBV7
 04CK5bzNPNmAeEcWeDULZD5GSVOqQbadOBGk66M0dcMaqc0KSK0JQfBEmeHmiwqM/jhcAxhzwR
 1NGcO8fUVnkH31L/h8sPysDd2pcla0RphtNkkNzYknHyZpjs2vv0/gXX9AAn+MI2oAAAA
X-Change-ID: 20261211-btrfs-tipc-61b-2a8d845ff3e1
To: stable@vger.kernel.org
Cc: FAN YE <fy15309206903@gmail.com>, David Sterba <dsterba@suse.com>, 
 Qu Wenruo <wqu@suse.com>, linux-btrfs@vger.kernel.org, 
 David Laight <david.laight.linux@gmail.com>, 
 Jakub Kicinski <kuba@kernel.org>, Jon Maloy <jmaloy@redhat.com>, 
 netdev@vger.kernel.org, tipc-discussion@lists.sourceforge.net
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796969249; l=1052;
 i=dickson.wu@certik.com; s=dickson-b4; h=from:subject:message-id;
 bh=cXYcuaWWTzxOBT5W7RW2PRvGZSYweNB7jX6muwUZkdU=;
 b=fLzXPhDvTkD8k9hN2rBFkxsaOFLlJOESFPKcShzTa18Z5P11akA5ycXZSAKO8urhv4Fu3C0sE
 XxQjwokSwg4Ab6rXlhd6+N91/Au4LDuEOHHleVmAGAJbcejvWhMIqka
X-Developer-Key: i=dickson.wu@certik.com; a=ed25519;
 pk=fxH7FS4FdojeJSGLJzgKdfO51Rvr4EW30yinj2mc1vg=
X-Endpoint-Received: by B4 Relay for dickson.wu@certik.com/dickson-b4 with
 auth_id=1647
X-Original-From: Dickson Wu <dickson.wu@certik.com>
Reply-To: dickson.wu@certik.com

Two fixes that 6.6.y, 6.12.y and 6.18.y already have. Each patch
notes what differs in this branch and what was tested.

1. btrfs: zstd: fix lost wakeup when waiting for a workspace
   (CVE-2026-98079), adapted to the global zstd workspace manager
   used by 6.1.y.
2. tipc: Dont send random pad bytes in RESET/ACTIVATE messages
   (CVE-2026-98097), adapted to the three-argument strscpy().

Both were tested on v6.1.194.

The backport and the test runs were prepared with AI coding tools
(OpenAI Codex agents, with review by Claude). I went over the result
before signing off.

---
David Laight (1):
      tipc: Dont send random pad bytes in RESET/ACTIVATE messages

FAN YE (1):
      btrfs: zstd: fix lost wakeup when waiting for a workspace

 fs/btrfs/zstd.c | 11 ++++++++++-
 net/tipc/link.c |  6 +++---
 2 files changed, 13 insertions(+), 4 deletions(-)
---
base-commit: 4560fa720c48d7341a248bbd0d722db71ba6b421
change-id: 20261211-btrfs-tipc-61b-2a8d845ff3e1

Best regards,
--  
Dickson Wu <dickson.wu@certik.com>


