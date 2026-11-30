Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.70.43.23
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796036865;
	b=R3mqQNZyN9MTWCZL5S3AmEWEAPo+UKwTPp2KH6PdwNSgjBKAnY9pOuv/wtAvXhs+v9+w
	 rsZrsmthj1Uh7B0WRSx7ahoUcgws9U9kfUwm5gkvhtoEEX/VaHqfiPrARkeuz/LUjfPAY
	 qon+Lhl2QkVJbB/kGC7lbjHJhPBvLv0Qw9YTA4UtiFa7Kca2OkZR6SoDD1OnW+oM56uIf
	 TfsbQymyqUeJ47ckHjVmhmOs7mdeNlnIOKpEh3Az0MZEFe/05HgeEqjQhMovDlp+kEeox
	 Mv4DvJkFvocSY23kUGl4j3YXRsdf1q15k7sw2I8kzmfjSOZng9Ibc58hbGfkdIJU3tA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796036865;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=aROCHECCrcFx5x6orDbTOf98kDztpUH41Njw46Lop6U=;
	b=iQnuYFEqmOA9yuDHGonPkk4LllNIw5651xJzk1eEtoud20wRvX9HyTn6SRRj0m7Ax35j
	 JldccXnIIo5LBHiYjpojHR66ZNg9MyjD8f+mr4eE/L48AEbLzk+26yjiik2aCNTsgZnES
	 jo9hovTfDnWmsmGIgTMma/yh7RJZNUzSWH6cqORI+hoOhlY/U2Rs3BJyw0TY7rv33o/kZ
	 o53Mm2FBEEI2dZqDtW7jJYfdHzfRGE/27GY6E3dO6rZTfo/WGdQaptXHYSRzqHcgbLpIj
	 yR/QOWVBv+x4v0aMZSLID2wEwn9yzT4NcIoO6EGGSVsDd6pGvkPqTjAvmEKKhehZWgw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=raidlab.org;
	spf=pass smtp.mailfrom=raidlab.org;
	dkim=pass header.d=raidlab.org header.i=@raidlab.org header.a=rsa-sha256 header.s=protonmail header.b=CrD3xBQD;
	arc=none smtp.remote-ip=185.70.43.23
Received: from mail-4323.protonmail.ch (mail-4323.protonmail.ch [185.70.43.23])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD3E1606A320;
	Mon, 30 Nov 2026 11:07:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AD3E1606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=raidlab.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=raidlab.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=raidlab.org header.i=@raidlab.org header.a=rsa-sha256 header.s=protonmail header.b=CrD3xBQD
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=raidlab.org;
	s=protonmail; t=1796036860; x=1796296060;
	bh=aROCHECCrcFx5x6orDbTOf98kDztpUH41Njw46Lop6U=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=CrD3xBQDKv0crKDFJrt3cB3c8NOKFz3Z12w2zQsRgeTWns/WJfpM/V9BJ9Se87ifC
	 pvjY8LkwLhWb2KDFHDayB7Q0e6Isv2qH76IsYlDJmv9z92ffBPh3LOyI2eT401I7I2
	 QitBJPP2C904wy2hzxUZvrEyi7dbj9Wh/T6Sri/+EhfDiysLQ4SRVariIyJIP7rEJd
	 nmv6PnYrIBeYL1BByMnjPv2HQuJ+et64nKshxqQjowLLlZ7CitGES5nGt64GneAjym
	 HlBo2RDKLs7M2wx8DQCk13XoaNSfuhOBTFNWrwsm+YhwGQEie5twLifPvZvCm/6ZEW
	 LRxNcLXdw/Bjw==
Date: Mon, 30 Nov 2026 11:07:36 +0000
To: Johannes Thumshirn <johannes.thumshirn@wdc.com>
From: Miroslav Cimerman <mc@raidlab.org>
Cc: linux-btrfs@vger.kernel.org, David Sterba <dsterba@suse.com>, Chris Mason <mason@kernel.org>, Naohiro Aota <naohiro.aota@wdc.com>, Qu Wenruo <wqu@suse.com>, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 2/3] btrfs: zoned: wait for zone finish works at unmount
Message-ID: <CzunFTasD-XCbs48-aH6OEMA2cnQ2I9EJshZB8JwHu7GSzbtrsMunbbwIsvvGjzttmMOrIsS6joQC1hHXdGLi7eELkqKgdc1FKWkxkdYLRA=@raidlab.org>
In-Reply-To: <78aa9b15-7e26-4481-8c2f-77834137c5af@wdc.com>
References: <20261129235226.459661-1-mc@raidlab.org> <20261129235226.459661-3-mc@raidlab.org> <78aa9b15-7e26-4481-8c2f-77834137c5af@wdc.com>
Feedback-ID: 232820807:user:proton
X-Pm-Message-ID: 5661a75e2aed94d3d2b2000e6ca1d2b371f14d9d
X-Mailing-List: linux-btrfs@vger.kernel.org
List-Id: <linux-btrfs.vger.kernel.org>
List-Post: <mailto:linux-btrfs@vger.kernel.org>
List-Help: <mailto:linux-btrfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-btrfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-btrfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-btrfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

Hi Johannes,

thanks. Sashiko pointed out another case: a block group removed before
unmount. I have a v3 prepared that adds a hunk to 2/3 that waits for
the work in btrfs_remove_block_group(). 1/3 and 3/3 stay unchanged.

Sashiko's review of 3/3 also found an older bug in the zoned allocator.
I have a separate patch ready for it and will send it first, since 3/3
relies on it.

Can I keep your Reviewed-by on 2/3 with the new hunk?

Miroslav
