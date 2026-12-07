Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.182.15
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796646398;
	b=ZvPIdW8xE4gcQhTNIk0A2eANGXKNDylYz1P7ZCMauFJxn7zv3QYExGwGlzvoW8VoGYSM
	 7C64q2VqbQLfd1eGLvw0iaHTnzIJmepPc+3auuabZoa7kLtESorA7+2/wbRcxiBS65/eY
	 9zZlLIJFXw5iMhpVNE9ySl7jHmB549LkaT8aXDmFUnsn5IG31rkSnAQXEGqqz6TqOB7qX
	 DHXP2NNwxGWIrEgbbfGk15oIO/WJzWlBIPmKKDJ++NgMzYTtrG+S2awstC17khN4XW6n6
	 jRHb1MLEOtTBg8a7SwLEscyoCJ1Due9PxNhVhIuTknjNQYJ5QaqGYDhoaGjEbLzN0Gw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796646398;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding:X-ZohoMailClient;
	bh=IPY6CrOPiaX6n9/behnod1MEWyrGgLYTCD7W5W1Oz1c=;
	b=r1dARbCe2tuwTt0QRWDeC2h1t9Ix0lo3zWTVzhbE0QhJuV1+fhFuzUXATeIsxCZR6KI7
	 zDBaGr0uqURvsaGiTZ5YY36qFEDZ3UPDHqxImMHpnAgkKbnbgmTJW2EcN1WktAjAaZML6
	 yrHigwVYfaqfO3Jd7iMgftl1b7ySZu7NyOwreDO1Xr+4r/Jk1QEFzwpZZhh1AqKv2lZhR
	 WO8OubG6WSpDXTGbLaI5pMY+WHBq3wBEKdRb8FhH0HWJpWY6erZD8W1gU2b7Lbm/8+3fB
	 1wzIHPo85luQfQKKqOm6Mt8G6sLijZjtenuZ2N4ibw33twtGnqNKAk5rw+NCoXFfTQQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.beauty;
	spf=pass smtp.mailfrom=linux.beauty;
	dkim=pass header.d=linux.beauty header.i=@linux.beauty header.a=rsa-sha256 header.s=zmail header.b=qBTHbSec;
	arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.182.15
Received: from sender5-op-o15.zoho.com (sender5-op-o15.zoho.com [165.173.182.15])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53EB4606A31D
	for <linux-btrfs@vger.kernel.org>; Mon,  7 Dec 2026 12:26:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 53EB4606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.beauty
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.beauty
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.beauty header.i=@linux.beauty header.a=rsa-sha256 header.s=zmail header.b=qBTHbSec
ARC-Seal: i=1; a=rsa-sha256; t=1796646396; cv=none; 
	d=zohomail.com; s=zohoarc; 
	b=My6QvFi2OCQkg7TGrZfXizO45V3VL/NvJDqg9pzgoCRD7nRk0v3fipsshqI1K404Bk4GMVz6xSwgbDzuf8aHw24cmRb9Kkeh4fklJySohSgh4AcpW7wmEWCh/84FWamOeUEzl/0vGEof+jDgkNR2niXJHFeHbrmiAL/VEQ741Q0=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com; s=zohoarc; 
	t=1796646396; h=Content-Transfer-Encoding:Date:Date:From:From:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To:Cc; 
	bh=IPY6CrOPiaX6n9/behnod1MEWyrGgLYTCD7W5W1Oz1c=; 
	b=J7AbyvQRl6ot7+/699mBeuNuY/A52xvR8TdnjoH22fOql/2tIIUabE3w2qPCgHCTDtVWVfWvjwLi+TCgR69SHSu9htTXTgBLcKMUxCoDhYkYYGX6wEoSGjinrTjtSqIJiKfRFmybfs0fp4Nhul4T0jSkySWNjalJn8sNTrHnG4I=
ARC-Authentication-Results: i=1; mx.zohomail.com;
	dkim=pass  header.i=linux.beauty;
	spf=pass  smtp.mailfrom=me@linux.beauty;
	dmarc=pass header.from=<me@linux.beauty>
DKIM-Signature: a=rsa-sha256; b=qBTHbSecyVGTBOeSkDPzPVZ8gd9GuB4tLBlMy3nffwjYG+3oC4oW6/Is5Vq8hqcL4qjTLFKSESP+3sR0pssC4YukatQ++zZqV5aGMQX64NPPQJuktZzcL7HrnwP1ggyEuLCJnx2BYq35VrxonmiMN/UpmBVWz2XInAXxs0LtUJs=; c=relaxed/relaxed; s=zmail; d=linux.beauty; v=1; bh=IPY6CrOPiaX6n9/behnod1MEWyrGgLYTCD7W5W1Oz1c=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1796646393205468.22679189599376;
	Mon, 7 Dec 2026 04:26:33 -0800 (PST)
From: Li Chen <me@linux.beauty>
To: linux-btrfs@vger.kernel.org
Subject: [PATCH 0/3] btrfs-progs: fix RAID56 reconstruction reads
Date: Mon,  7 Dec 2026 20:26:27 +0800
Message-ID: <cover.1796645586.git.me@linux.beauty>
X-Mailer: git-send-email 2.52.0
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
X-ZohoMailClient: External

On four-device RAID5 and RAID6 filesystems, btrfs-map-logical -c 1
reads a 512 KiB extent successfully, while -c 2 returns EIO on the
same extent. With this series the reconstructed bytes match the file
on both profiles.

The read path overcounts failed stripes in a partial bitmap word and
uses a RAID table index to test the block group profile. On RAID6, a
read that reaches data and P reconstruction also leaks a stripe-sized
buffer.

Free that buffer first so a large scan can complete once the other two
fixes allow reconstruction to proceed.

Li Chen (3):
  btrfs-progs: raid56: free the zero buffer after data and P recovery
  btrfs-progs: bitmap: count set bits in the final partial word
  btrfs-progs: raid56: use the block group profile for read tolerance

 kernel-lib/bitmap.h       | 2 +-
 kernel-lib/raid56.c       | 2 ++
 kernel-shared/extent_io.c | 2 +-
 3 files changed, 4 insertions(+), 2 deletions(-)


base-commit: b32e9669f88ada35c203513ff0d8c7aaa017d91f
