Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.70.43.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798863150;
	b=SFT2X584hjV54014fEyJo87umgq7SDwdEAF6Ezp3+HS9ReNlguSmzpmNTC2eNUjU7r6R
	 Y7fm7nYJtYfqwE7tpXoT3jR0hKGVC/8Wia9P4I0GP03HXidQQem1F198hDJiHD8xTwPEa
	 Ncf5+WPaQubFB864Jr6fvc8AH9oA95+orRsW5p2wH9Txt/mZgdenBU3UlluHkctJdX1rL
	 xBUeuYVUj9FKs8xig0GYZBBn8gjoukFleZSHSCDrdJOwFRffOosTIlYsxUaj/XeOrrB2z
	 KBpwpjuanmlOsoJh9/OdnAxgdMqw+pPjStFZKA0wAwcvpvWC4UlwBpHo4yNNXEJlQkw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798863150;
	h=DMARC-Filter:DKIM-Signature:X-Pm-Submission-Id:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=pbL7p0VR/HnjgVLZB6Vxz7WcZDdDr3RmfC80UGnqY0s=;
	b=HVzvMiMp3CARV7t55sRbfkM2yqRi4LnQKwOz7BYYrRk5yFtWq/qWOV161T31KfhJ2HEV
	 Ze6/DBfEAR7lPjsG/IwbhEghuOa+Q4KSQPsjWwTgom9687eYHn/hulYCzpm+1Sj9Lf6kd
	 kjAks/z5P9XdosGgMqEqtd+mRUKNj3IbbVFYDPkoP7zBOyuNwzod3pjfBm578VNSxQA78
	 Fg6AUF/iHOzBxEcJc92yNOBgv1GWX88YVdNRJPCBn+s5Zd53hwxfaZFWcoPLPJ53c+dBi
	 Qbc0LET36Ssc6mgdDHCcXYJOlZB5ZXSdfDlOY5WoKI5b3mCwC9XC7vwt+LHYCzPN7nA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=raidlab.org;
	spf=pass smtp.mailfrom=raidlab.org;
	dkim=pass header.d=raidlab.org header.i=@raidlab.org header.a=rsa-sha256 header.s=protonmail header.b=4drHDw7a;
	arc=none smtp.remote-ip=185.70.43.171
Received: from mail-43171.protonmail.ch (mail-43171.protonmail.ch [185.70.43.171])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7BF00606A31F
	for <linux-btrfs@vger.kernel.org>; Sat,  2 Jan 2027 04:12:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7BF00606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=raidlab.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=raidlab.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=raidlab.org header.i=@raidlab.org header.a=rsa-sha256 header.s=protonmail header.b=4drHDw7a
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=raidlab.org;
	s=protonmail; t=1798863147; x=1799122347;
	bh=pbL7p0VR/HnjgVLZB6Vxz7WcZDdDr3RmfC80UGnqY0s=;
	h=From:To:Cc:Subject:Date:Message-ID:From:To:Cc:Date:Subject:
	 Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
	b=4drHDw7aevAQOvdwtzBQP16xrmiMoFqqRLXrpjNviEaQ+wHiYbFZRIOHBuoaal+C6
	 dYp9f0mryNvTXhVYJBGRg2MEDnaXjLn0uBh+7GP1AdBj0NYhXxoSfR2015NX3UnoA1
	 Cd/q9JZZ2rNL4T30ZuUQ1l3Ygc+Hp/v3c36I5x058aWqcHGx/T2aFv7d7SHOUk+tCk
	 tXHzrGVNxw0qIeq5nAbZCOWere1rvBv5MLmIGWYBFiq9FmQVNj5Irn4Nw5g4djapd4
	 WrBYlxEvMBK4a5Lu04M3G1aOXxMtxRDXiziOw4DJWBfHgeb/3fHNGTRDqEP8uplc86
	 nXV94Ehyq6HmA==
X-Pm-Submission-Id: 4k1S200bv3z1DDLP
From: Miroslav Cimerman <mc@raidlab.org>
To: David Sterba <dsterba@suse.com>
Cc: Chris Mason <mason@kernel.org>,
	Filipe Manana <fdmanana@suse.com>,
	Qu Wenruo <quwenruo.btrfs@gmx.com>,
	Zhang Boyang <zhangboyang.id@gmail.com>,
	Christoph Berliner <caberliner@gmail.com>,
	Finn-Rasmus Lempert <lempert.fismus@web.de>,
	Ciro Iriarte <ciro.iriarte+software@gmail.com>,
	linux-btrfs@vger.kernel.org
Subject: [PATCH v3 0/2] btrfs: fix lost fsync data after a missed superblock update
Date: Sat,  2 Jan 2027 04:10:20 +0000
Message-ID: <20270102041022.3700441-1-mc@raidlab.org>
X-Mailer: git-send-email 2.53.0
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

An fsync updates the superblocks, but their generation stays the same.
If one device misses the update, its old superblock looks as new as the
others. The next mount after a power failure can use it, and the fsynced
data is lost.

Patch 1 fixes this for a failed superblock write.
Patch 2 fixes this for a missing device. Sashiko found this case in v1.

Qu asked why is it not enough to just look for the newest log root,
without having to force the commit and up the generation. If one device
missed only the last fsync, both devices can have a log root, and there
is no reliable way to tell which one is newer. The discussion is in the
v2 thread. Qu also suggested a review from Filipe, so Filipe is in CC
now as well.

Not fixed here: if one of two devices is missing, and the superblock
write on the other one fails, an fsync still succeeds. This is an older
bug.

After an interrupted device remove, every fsync commits until the
removal is finished. This is slower, but no data is lost.

Both reproducers print "old" without the series and "new" with it.

Christoph Berliner and Ciro Iriarte tested v2. I left out their tags,
because the code of both patches changed.

Changes since v2 (the first three points are from Sashiko):
- Patch 1: if superblock writes keep failing, an fsync commits directly
  and doesn't write the log first.
- Patch 2: the first fsync after a device went missing doesn't write the
  log first either.
- Patch 2: check for missing devices under the uuid_mutex. A device scan
  during the mount could hide the missing device, and v2 could lose the
  data in this case.
- Patch 2: also check for a missing replace target.

Changes from v1 to v2:
- Patch 1: no change in the code. The reproducer now uses dd.
- Patch 2: new.

v2: https://lore.kernel.org/linux-btrfs/20261229125517.90320-1-mc@raidlab.org/
v1: https://lore.kernel.org/linux-btrfs/20261227024106.2931963-1-mc@raidlab.org/

I used an LLM for help with this series.

Miroslav Cimerman (2):
  btrfs: fix lost fsync data after a failed superblock write
  btrfs: commit the transaction on fsync after a device went missing

 fs/btrfs/dev-replace.c |  3 +++
 fs/btrfs/disk-io.c     | 11 +++++++++++
 fs/btrfs/fs.h          |  3 +++
 fs/btrfs/super.c       |  1 +
 fs/btrfs/tree-log.c    | 14 +++++++++++++-
 fs/btrfs/volumes.c     |  7 +++++--
 6 files changed, 36 insertions(+), 3 deletions(-)


base-commit: 1dde469a00192a3331d783f5101a427a7add71b2
-- 
2.53.0

