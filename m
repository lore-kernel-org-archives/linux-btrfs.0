Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.127.231.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796293155;
	b=QEeAQ7BGJ1wTPtZsp8vJt48LTmfnNkjfIArjd2PvYbjBFwE6fKUmqt8TNAbBJwFZIO/2
	 Lg3Ji094N2D/INW5I4vzbuuizKYxbcVCDuLLIQbtaIhsPWUqif+jb976857XmTf94J65I
	 lDfZG2puova9LhRTFVz7LqoJyZuxuzGRtR9Z7M31eJfW7R53K2zkTPd+EapV7FZaUyzOC
	 ldgE2w0PEmHMOD4vPRvVo8GXcbrLBW6IbuJ6HxZa7WsC0WE6bWXJG+tcoh2LdPRX0rxzV
	 OBENt5IeZ70UsIBtC12H2eKJz//54LmphmQJVkSHCicWe4auFZhNK+xZBOl2Xlnw04A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796293155;
	h=DMARC-Filter:DKIM-Signature:Subject:Message-Id:Mime-Version:
	 X-Original-From:Content-Transfer-Encoding:Content-Type:To:Cc:Date:
	 X-Mailer:Received:From:X-Lms-Return-Path;
	bh=gcm16vaFpnyhb6y/NyRK2wK+K1tj5ZrtCMOlZTrXQqI=;
	b=m9jwthSUvoMHtnD4mp46iSkuVFqbtENMikcwemYzOg1TIHrrISubd4/m6ewcWYVRL7xc
	 s2NfipkcntPRf+YkdY8SX9zd3pWY4re1h4CdpA4KFN/AykDYDaU0FasYjQCgrlYEOUFmj
	 qES1v3WckxUvma1zCwv3mwfQl1HZfgehEjy7RkLGD24P+zdsswDbwANFFdLltxSPq7YnR
	 Ads/LK2m/khEXnCgkR6GHoQWo0jYj5Ju4gyJsIgSgnnMoJK5+PqNEqrkQsqn04WE8ue8i
	 veW10ROU8ojuyQjg5TAhbJHsAQcdZX5w8DDGDHlooR9CWCe6QCv08QLqcpOirOBbDnA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fygo.io;
	spf=pass smtp.mailfrom=fygo.io;
	dkim=pass header.d=fygo-io.20200929.dkim.larksuite.com header.i=@fygo-io.20200929.dkim.larksuite.com header.a=rsa-sha256 header.s=s1 header.b="l9BuuUq/";
	arc=none smtp.remote-ip=209.127.231.18
Received: from va-2-18.ptr.blmpb.com (va-2-18.ptr.blmpb.com [209.127.231.18])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 05F57606A32F
	for <linux-btrfs@vger.kernel.org>; Thu,  3 Dec 2026 10:19:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 05F57606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=fygo.io
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fygo.io
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=fygo-io.20200929.dkim.larksuite.com header.i=@fygo-io.20200929.dkim.larksuite.com header.a=rsa-sha256 header.s=s1 header.b=l9BuuUq/
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 s=s1; d=fygo-io.20200929.dkim.larksuite.com; t=1796293147;
  h=from:subject:mime-version:from:date:message-id:subject:to:cc:
 reply-to:content-type:mime-version:in-reply-to:message-id;
 bh=gcm16vaFpnyhb6y/NyRK2wK+K1tj5ZrtCMOlZTrXQqI=;
 b=l9BuuUq/6893oyRHDYlqTmy6d+1JR89uf6NVKddsDi8ZE80b8PBPcq+73eJjeXtVlUj4Fp
 gCX9aiX/NvKW5J9ljyRL1C+F5Q2/5ArBKHTFltB+n8jXr+4gcqLFLQS8YPAvjrZzAnk729
 +ck34qAPU/ff++MPJ0wrJQ2xonkVize/KCM7M/7PoZwZ46H3aDeNnhCAdqb9gQ1+uYDaNd
 Ghqx9kEFuDEE0CBDP4I3JwwM4BNf2fs3/hj9AoGPMlekK+9EPlpjAHThnixqgC2BAjSpB5
 cb4oTfBQPJikT2FnZOPuXxEZxKOnTkYNAfpGwx3R2lnAHRw/Le14C0B9h3Y1lw==
Subject: [PATCH v5 0/2] btrfs: zoned: fix activation deadlock and zone finishing race
Message-Id: <cover.1796287795.git.zhudongjiang@fygo.io>
X-Mailing-List: linux-btrfs@vger.kernel.org
List-Id: <linux-btrfs.vger.kernel.org>
List-Post: <mailto:linux-btrfs@vger.kernel.org>
List-Help: <mailto:linux-btrfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-btrfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-btrfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-btrfs+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Original-From: Dongjiang Zhu <zhudongjiang@fygo.io>
Content-Transfer-Encoding: 7bit
Content-Type: text/plain; charset=UTF-8
To: <linux-btrfs@vger.kernel.org>
Cc: <johannes.thumshirn@wdc.com>, <naohiro.aota@wdc.com>, 
	<a2jphilipp@gmail.com>
Date: Thu,  3 Dec 2026 18:18:56 +0800
X-Mailer: git-send-email 2.39.5
Received: from pdzhu.teiron-inc.cn ([183.34.167.38]) by smtp.larksuite.com with ESMTPS; Thu, 03 Dec 2026 10:19:06 +0000
From: "Dongjiang Zhu" <zhudongjiang@fygo.io>
X-Lms-Return-Path: <lba+26b11421a+512347+vger.kernel.org+zhudongjiang@fygo.io>

This series fixes a self-deadlock in allocation-time activation of
non-data block groups and a race between concurrent attempts to
finish the same block group.

It contains patches 3 and 4 from v4. Patch 2 needs further design
work, and patch 1 overlaps with Johannes's work, so those two
patches are deferred.

Changes in v5:
- Split out patches 3 and 4 from v4.
- Add a Fixes tag to the activation-helper removal patch.

v4: https://lore.kernel.org/linux-btrfs/cover.1795600611.git.zhudongjiang@fygo.io/

Dongjiang Zhu (2):
  btrfs: zoned: remove obsolete non-data block group activation helper
  btrfs: zoned: serialize zone finishing per block group

 fs/btrfs/block-group.c | 38 ++++++--------------
 fs/btrfs/block-group.h |  1 +
 fs/btrfs/zoned.c       | 79 +++++++++++++++---------------------------
 fs/btrfs/zoned.h       |  8 -----
 4 files changed, 39 insertions(+), 87 deletions(-)

-- 
2.39.5
