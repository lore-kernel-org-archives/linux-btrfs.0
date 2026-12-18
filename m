Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797576793;
	b=P5JcrNLuR19No5HGcHV2YgrDSJO2iKpxsy+tzsF2X8WF828em4s9gxY9pM3QPQHByhID
	 ZQURNds14PQVkggWFNFEiTlNAceBDBdiuqkLSwms9wGLY/w2TQLZTgHaGgt3s2ceDg2UW
	 SQXMJQuTE//i8dnrLSxCh61wqMX+3r871zadj09x9xTkJtHxUBxaYKTCyYQKu0eGf6AXD
	 qXeH/JjdHoe7Rqct6iX17R649IZfgRGpFCNDPRsLRAvj2muJn2iKz0G3BorlJCseWODso
	 6CC+K7junkmks0Ac5iQaOmq1k5HWwG9dh8Ld7gshGGimTEiff3WhF/jwzhuUnEOHlQg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797576793;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=bkNbM9IlykkB7CZTEbYsBLYy7GtwZ7EONISBAs6imuo=;
	b=avaKTXw3Im0vrnKvD3CldAac5Ps4aCIergpLgKhtDgaVKepAntXcjiChtWXdLzJ4gjJt
	 Rsy00xNXK5bC0L4VQ6ldvhT9Q2YyBIbpKRqmezA60qSaESyLn54OaRFBwYzKIxxzMjzoY
	 j4WCN04/eW3QzGMBb+Mt2O63IigE2jxod7ht5PfRFW8BBqbz6gZOVXvTQ5AB3keSsUErf
	 293XO5IYftivED5ZWDOYfTNAlZByxGdyk2VMzN3EuNOFz8Unbk9leUteImh40Z2Y8Kk07
	 xyx87PU0n0S4tYlBydtl6lU8QeWh86V8+C9pjh7VLNxGg/r0iepgYi2OAr1LdUdXmSw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eLwqFVxF;
	arc=none smtp.remote-ip=209.85.215.179
Received: from mail-pg1-f179.google.com (mail-pg1-f179.google.com [209.85.215.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92476606A32D
	for <linux-btrfs@vger.kernel.org>; Fri, 18 Dec 2026 06:53:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 92476606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eLwqFVxF
Received: by mail-pg1-f179.google.com with SMTP id 41be03b00d2f7-ce1b586179dso222451a12.1
        for <linux-btrfs@vger.kernel.org>; Thu, 17 Dec 2026 22:53:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797576793; x=1798181593; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=bkNbM9IlykkB7CZTEbYsBLYy7GtwZ7EONISBAs6imuo=;
        b=eLwqFVxFnSywg6MuV+nRTiF3glJfKerUqcqis/3qum7SYlTEzcTEVndlSgXaGa4yoV
         dhRMDF8Wo6HQdirfxvwVjisK0iT6WRLjZetjI+PvlBMKnOhRSGHhPj6eUqzWsOdfrzWs
         hOEUcTQCwkyw6BShzpIZ8G5wdrFaFHqCjm0aBMCKpPp2tiFyRQ6665yeXm4uk+1IIbv4
         nbzHCXXqY4MyD1BwT5wr+4O7N8Q2v3Fjh7VnKQXq9syNDi/1jQs9CCAAL5+GBXMKHkAB
         0RsTRvvp5jnQyUXaTECY8hQ9vM3ogY9BLtydQ/LkJsnDW1vBkho+1JNCEyYkOcdfJ1RT
         Y1+Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797576793; x=1798181593;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bkNbM9IlykkB7CZTEbYsBLYy7GtwZ7EONISBAs6imuo=;
        b=SKkqCqZqlxeYp+bEIt6MeK5eTcFqroIr+3I7FolCaE1wOnKYdOJCDIgw2zSv4RNZgE
         50GqBtFPWSbsGW2nzLbxJ3tDFvp3HTQGpCIB2I1Dhs8yiQ7RTshI+l+UD3XK8m1GqAAM
         XHyGNIuDEpXkUfRTwQxKg2X8kLxWa0GrbqEOt7gBhxne6dsJE04c7i01VAcy608/qr8K
         f5Wv3DxPjXled3i41J/+7UpCRpFrKYwuSGia9ZnTz4a9YnhTJXWiO/8/Rvw/ImTxOJQn
         PwLBUptxygWlGHKwm1d10mbyU/Pg+PCnN30lje5uddU5i9SouT4SYW28BbUc6ku2vxgb
         X1Gw==
X-Gm-Message-State: AB4q+uHZCJiVSCJYpBV7xTbR8bpWqw6KhyhT90kPfyspccTQpgkSyQG3
	Myu9ztUrQMnQTecs7woy8nPL1uscQoEZy44y9pyG/qjP9v9OPEK472Uune3MONLc
X-Gm-Gg: AZFdTZdNfpAMm7irgdwwiCKQl9Erl6d29N8Cl/zYmdlqAL4G4LOw5KDx82ThFa5LgHo
	xKX15OQtcTKXWbh3E/byEmJTLFVyXf89zD3xxP8fRsjleQiiCmAjfN8CJRnXt5sgV20q0zWDa8c
	W1w1Tu+bIqnRdQTkjMZte5Z/G6wgdnZhtzaJM5I611BNMC3/jg8SLp22QEZnPoYlMlFoVfqZ95Y
	+Bdi8b3cax/I4ZjyaNaVJurBgLESzbPaFIwYFpq28v5tAv0H7meS9t529eVRlYGBw9K6NB0QnDi
	JyXvUJnaZJUfPgaH23gE8XZBNvobvFOMX2tIcRr2q3sFyIxp1+/FOk85WHT7S0rDLh0MhYb14Cd
	xj2qsIbqLm6d1OYEfPH8BGpGRmwkOrp8hdnNBpcNS4npEgEfYpkGesJfFrysg0rIAZn2PhsW4lE
	JVd474MKWsisXWYHSciGMDRPBrl8g5z1OF6jKy3ojLdfLP2MOLCVAPAOITYhSgg3vmQHa2azOBd
	PGgJHUvAnrSunga6NDNa28UtzYBc8fdG4UkFpHKyJDhqN6D0rXaJbAD/kdAiU86T6nEcLn1F2jI
	04yig51qEzXqKiwAAxdBUQJVZ7qUa5yJioSGskfYY4EXhXMg6YmtrUqqKCc=
X-Received: by 2002:a17:90b:4a87:b0:3b9:5105:634c with SMTP id 98e67ed59e1d1-3b970179edbmr2419543a91.28.1797576792657;
        Thu, 17 Dec 2026 22:53:12 -0800 (PST)
Received: from localhost ([154.192.224.17])
        by smtp.gmail.com with UTF8SMTPSA id 98e67ed59e1d1-3b934ba4acesm19878762a91.7.2026.12.17.22.53.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 22:53:12 -0800 (PST)
From: Umer Saleem <umer.saleem.lke@gmail.com>
To: linux-btrfs@vger.kernel.org
Cc: David Sterba <dsterba@suse.com>,
	Chris Mason <mason@kernel.org>
Subject: [PATCH 0/5] btrfs: fix async discard queueing failures
Date: Fri, 18 Dec 2026 11:53:01 +0500
Message-ID: <20261218065306.947057-1-umer.saleem.lke@gmail.com>
X-Mailer: git-send-email 2.47.3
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

btrfs_discard_queue_work() returns false when async discard is
disabled, when discard cannot run (the filesystem is read-only or the
running bit is clear), or when a non-empty block group is not data-only.
Callers that drop the unused_bgs reference after queueing can then lose
the group from unused_bgs and the discard lists; callers that have not
queued an empty group yet can miss its initial discard. The group stays
untracked until it is reused or another path queues it again.
btrfs_discard_check_filter() has a similar window: it removes a block
group from a discard list before adding it to another, so discard
stopping in between drops its discard-list reference.

Patch 1 makes btrfs_discard_queue_work() report success, keeps groups
on unused_bgs or the retry list when queueing fails, skips
btrfs_discard_resume() while read-only, and fixes the flip_async tail.
Patch 2 uses the return value in read_one_block_group() when mount-time
queueing fails, and patch 3 does the same in scrub_enumerate_chunks()
when a read-only remount races with scrub. Patch 4 makes
btrfs_finish_discard_pass() fall back to btrfs_mark_bg_unused() when an
empty untrimmed group cannot be queued after discard is stopped during
the pass. Patch 5 retags and moves the group in place in
btrfs_discard_check_filter() so its discard-list membership and
reference are kept.

The series applies on top of a separately sent patch:

  btrfs: set discard running before punting unused block groups
  Message-ID: <20261216062520.217861-1-umer.saleem.lke@gmail.com>

The discard-list bail path already holds a reference, and the
free-space-cache callers are left unchanged.
btrfs_mark_bg_fully_remapped() needs separate handling for its
fully_remapped_bgs state.

I reproduced the remount, mount-time, and scrub failures on
btrfs/for-next (d175eb4783a2) and tested the fixed paths in a VM guest
with kprobes and btrfs tracepoints; W=1 builds and checkpatch --strict
--codespell are clean.

Umer Saleem (5):
  btrfs: keep unused block groups when async discard cannot run
  btrfs: mark empty block groups unused when mount-time queueing fails
  btrfs: mark empty block groups unused when scrub queueing fails
  btrfs: keep empty block groups when discard pass queueing fails
  btrfs: retag block groups in place in btrfs_discard_check_filter()

 fs/btrfs/block-group.c |  26 +++++++---
 fs/btrfs/discard.c     | 111 +++++++++++++++++++++++++++++++----------
 fs/btrfs/discard.h     |   2 +-
 fs/btrfs/scrub.c       |  12 +++--
 4 files changed, 115 insertions(+), 36 deletions(-)

-- 
2.47.3

