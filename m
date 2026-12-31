Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=167.104.49.167
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798742649;
	b=ONXw+gpoFK1vdSgualj8r4isn0f1iU+DSxTgBXpt/rcGziCh0VBxkaoSOIgWIWubY/fW
	 UStGbhQw26+veOHTzUNMWTlQpqczx6RmCHURBGa8L0W/tTF6Y23X2B2xH9nYxB/w3fVjq
	 YtZGGGeKWzgycI2+brfciJ9+QuWJzP5dFTjNV1Lo/F25znhIYs8C2cDjSZtcSr5DFNFxL
	 O7Y9cH1KALCKyvjRYPe6E0TM6QKQAjOduQIjRLmks5IR/PU2bLArJkpKcSkFLOcxsW1Ua
	 2xi5622fzOUgpajMi/Kg2itvfcigr+P8Y0JGpOsNBwubY+ZI+Tch4S0C7UREhO9cSuA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798742649;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:Feedback-ID:
	 X-Pm-Original-To:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-MIME-Autoconverted:
	 Content-Type;
	bh=PiSADiWXHiOAu55dS7n8wZB2ximI9M78IcsgatLrf0Y=;
	b=bL92c7BvF20nMaY4zz1266IWKHeUwPUWHCOulINAL9GRGWBkp6lrFKbt/4InuFUGyApT
	 9qQTWEGjQbP1Vg87WGkSicb4X+5U8gUyZJE/PXgkL9jXqZlHSuju7hPlk4/aJpuuVpEyj
	 0qp5anDcK70EHTcVfW7t3aJmKWZhREKAm9N0XiG5sh8euYQzc+++suQsaNg5mrxFQTHwY
	 JliF+84xCl0YYe/IBzLeA1Ss+vfRShIcS1QcQVeiRdukM3txlAK6kihcNWqrbo2RhPCPq
	 y56KNpEYxggrgO1jG2u/P8cgMoDk5WY8BdgijOFTeI+Kb/w8IoW1u8St+cLwuIw3TuQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=flaviutamas.com;
	spf=pass smtp.mailfrom=flaviutamas.com;
	dkim=pass header.d=flaviutamas.com header.i=@flaviutamas.com header.a=rsa-sha256 header.s=purelymail2 header.b=w9TMDx5t;
	dkim=pass header.d=purelymail.com header.i=@purelymail.com header.a=rsa-sha256 header.s=purelymail2 header.b=GmC5LSBs;
	arc=none smtp.remote-ip=167.104.49.167
Received: from sendmail-50.purelymail.com (sendmail-50.purelymail.com [167.104.49.167])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89D78606A689
	for <linux-btrfs@vger.kernel.org>; Thu, 31 Dec 2026 18:44:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 89D78606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=flaviutamas.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flaviutamas.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=flaviutamas.com header.i=@flaviutamas.com header.a=rsa-sha256 header.s=purelymail2 header.b=w9TMDx5t;
	dkim=pass (2048-bit key, unprotected) header.d=purelymail.com header.i=@purelymail.com header.a=rsa-sha256 header.s=purelymail2 header.b=GmC5LSBs
DKIM-Signature: a=rsa-sha256; b=w9TMDx5tgxKF7PUMb4HWYD0GtkFSmB9mBrGlsHgKuriz2z0yMCOM9uCFzEpRdawX/E2Zs3eQ+JtBEiZnmdvY1r+dFpy4bYuJZOo14dhAZs85cTVujxG5MwA6H8aFuxMYXIWoIQpB3WYXEjs3wwW68N5IacIJFPHl/s5rCvgspcx7rPcMFwiONW3YdixMsb1iZCxdO0JTpnLAZC4uFotZnbCrBHRMerfoTHW/7TdEs1gMASbhu/rLe73nNHwBMYF7yCPhD1q9lJUAaqkSfm2YpcPgsrlGMV/liM8AD/8sToHn7qc87hFMUITc8UM8SfMngrL2OEpcs/pvCeKa8KhZ+A==; s=purelymail2; c=relaxed/simple; d=flaviutamas.com; v=1; bh=FjsG+YHbCGajVpG2vBtGlHztriUM4+wULurjOFTgKk8=; h=Received:From:To:Subject:Date:Message-ID;
DKIM-Signature: a=rsa-sha256; b=GmC5LSBszG67FrLDEFDHPwlEcA1K0wX62C2qK2wLmAMyD2F8aHAszULF/3aBCztLJrJ6SDBGUntNyg1AGP2QpF+fQFoEIkDoUvY2uzdm/NzD6djrwaePjJaGUcAshGKP7hWqdIV3sy+CXBztVMjirHciXGcb2cxDkUQlmZdV5fhtEZ7Fd/gGJsAHrsCSEXTIQRRkpeaAxbVZe68RhsCsqn24mmvsyIRepsWVdyQWazQ/93qKtkMJqXbNDe5sn8AFu9uoPlSli495iHED2nc7V1EUzih/xkm6Jc/Er4VoUFBdLsKi6N1fMs/gk9dMYXr4MxkicqW0wanaPvKftqAhNg==; s=purelymail2; c=relaxed/simple; d=purelymail.com; v=1; bh=FjsG+YHbCGajVpG2vBtGlHztriUM4+wULurjOFTgKk8=; h=Feedback-ID:Received:From:To:Subject:Date:Message-ID;
Feedback-ID: 10499:2367:null:purelymail
X-Pm-Original-To: linux-btrfs@vger.kernel.org
Authentication-Results: purelymail.com; auth=pass
Received: by smtp.purelymail.com (Purelymail SMTP) with ESMTPSA id 2022306166;
          (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
          Thu, 31 Dec 2026 18:43:48 +0000 (UTC)
From: Flaviu Tamas <me@flaviutamas.com>
To: David Sterba <dsterba@suse.com>
Cc: Flaviu Tamas <me@flaviutamas.com>,
	Chris Mason <mason@kernel.org>,
	linux-btrfs@vger.kernel.org
Subject: [PATCH 0/4] btrfs: batch indirect data refs per inode
Date: Thu, 31 Dec 2026 13:42:49 -0500
Message-ID: <20261231184320.404973-1-me@flaviutamas.com>
X-Mailer: git-send-email 2.56.1
X-Mailing-List: linux-btrfs@vger.kernel.org
List-Id: <linux-btrfs.vger.kernel.org>
List-Post: <mailto:linux-btrfs@vger.kernel.org>
List-Help: <mailto:linux-btrfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-btrfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-btrfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-btrfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
X-MIME-Autoconverted: from 8bit to quoted-printable by Purelymail
Content-Type: text/plain; charset=UTF-8

I had noticed that my bees de-duplicating process seemed to be stalled
and constantly running and it turned out that the deduplication process
was running at a throughput of ~1.2 MiB/s because 90%+ of the CPU time
was being spent in add_all_parents(), which is O(N), and is called again
O(N) times for an overall O(N^2). The issues seemed to be centered
around VM disk images and build artifacts.

With this patchset, replaying a set of logical addresses captured from
bees through LOGICAL_INO_V2 improved from 38.5s to 9.1s (4.2x).
I've also included some microbenchmarks of this part of the code, which
show performance is either much better or steady:
https://github.com/flaviut/btrfs-backref-benchmark

Note: this was done with heavy AI assistance. I understand what the code
is doing and what's going on here, but I am also new to BTRFS and
filesystems in general, so extra scrutiny is welcome.

Flaviu Tamas (4):
      btrfs: use rb_find() in is_shared_data_backref()
      btrfs: walk leaves directly in add_all_parents()
      btrfs: record resolved indirect refs without a parent ulist
      btrfs: batch indirect data refs per inode

 fs/btrfs/backref.c | 528 ++++++++++++++++++++++++---------------------
 1 file changed, 287 insertions(+), 241 deletions(-)


base-commit: 1dde469a00192a3331d783f5101a427a7add71b2
--=20
2.56.1

