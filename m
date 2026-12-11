Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.137.202.133
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796969560;
	b=Skrh4KU6CB9NlxE9H4V2GXrLSHat4VhcAYt0egOwCdIQ0m97bODQxEcNN0r9BnDwuyDI
	 ++IlD22axMhFlRLVSLb5WS3Kbpezqu0dqf6ZSgTfXcrpb9ailQ25Pk1dWloWcN0G7LK/d
	 bYTFfn8ozMGErp9ilCFCDYyzflMOrUf4NsfQmHHCr77MYWzCRNdFdLr//cz3yMO5+BIGP
	 ALDDTHh9/ROWJzPJdEbFNELx3Tzep78rgvEQbF2vE5s/AoOj58Rnmtd5OZaIX0ffogd2P
	 pcxip5sW33jM8T8da4QT+bQby1KL5upE8k3N6dazqr5Op1UHhtvxFjry8wuVHtsuXGQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796969560;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To:X-SRS-Rewrite;
	bh=M7NmYC/Iylm9myghHwqILim55SAUt9QrM+UZYk0eJlw=;
	b=HwnLFoEMFXnuY1bNeZmbvM4b3oshrkDqA9mNIljGGbU+jN1lfmbK3oYi+KhUU0ONHdB6
	 ooxzRb182S3AO/GyAxD9Zlo8jUcHqa72WpjdsFcaqxBeDPhiMjDsPBwc4AbeW04uwrMmO
	 8WDFs2sn7J0qOxG8dch2bmEyGomG4TS0sKbSfH4JXoQOqGeOeQEG3m0s34f1cckzDbUE+
	 OVB6MZ8GKj0jt5hT3IuG9KBmLfQgIPqXhkUcYIZAVaJ+KqB5Y5+6QVCiR6RP5SpmW5TAU
	 1eO/lLgMOXvhLv+IOQ1soCqcgBWQk63daGDNqlW8NZUJVDbocJtu/Byp7Bb83K2JMUw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=infradead.org;
	spf=pass smtp.mailfrom=bombadil.srs.infradead.org;
	dkim=pass header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=oew3uMOL;
	arc=none smtp.remote-ip=198.137.202.133
Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE9BB606A695;
	Fri, 11 Dec 2026 06:12:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AE9BB606A695
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=infradead.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bombadil.srs.infradead.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=oew3uMOL
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=bombadil.20210309; h=In-Reply-To:Content-Type:MIME-Version
	:References:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description;
	bh=M7NmYC/Iylm9myghHwqILim55SAUt9QrM+UZYk0eJlw=; b=oew3uMOLrRrkVlvx04kZec+yjw
	7enPDYyERPGhPi4rd+rvLNIhPRrDAfOxrci8Yz5BSGsmv/2qrjjz4stTUneDdo0XG2qsJyBvriVsx
	CoDiZ4iF4UqnRI+ePmrtmiJCwpHKEPffQMCUHdBwqIM5Ut2I2dbBeKAJKCOti74xHIyw/ZWbH4pdL
	BpaLr09a3dlr49PgNXFgYhyipyk5DRpni2qyXDhlt1Q0YHP/SIGO8spLd6f7R6qTo7/M0WTpmPNJI
	amREKaAUpr/ZU+J29Fp+jVWDOISQ62HuGrNYzd3ddiejNW5iymnyHQRgKOfNstNVdBe9fx8sIUbiV
	hybKSXuw==;
Received: from hch by bombadil.infradead.org with local (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbtrz-0000000HOXB-0mBE;
	Fri, 11 Dec 2026 06:12:39 +0000
Date: Thu, 10 Dec 2026 22:12:39 -0800
From: Christoph Hellwig <hch@infradead.org>
To: fdmanana@kernel.org
Cc: fstests@vger.kernel.org, linux-btrfs@vger.kernel.org,
	Filipe Manana <fdmanana@suse.com>
Subject: Re: [PATCH v2] generic: test fsync of file written with direct IO
 after inode eviction
Message-ID: <axuUV4MFTj_GnG3t@infradead.org>
References: <6b753eda6aa996301d0ed075f305f1927459046a.1796305225.git.fdmanana@suse.com>
 <ccf7ea4b1f1b955a83525cd91b3702ecba35bfef.1796327047.git.fdmanana@suse.com>
X-Mailing-List: linux-btrfs@vger.kernel.org
List-Id: <linux-btrfs.vger.kernel.org>
List-Post: <mailto:linux-btrfs@vger.kernel.org>
List-Help: <mailto:linux-btrfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-btrfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-btrfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-btrfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <ccf7ea4b1f1b955a83525cd91b3702ecba35bfef.1796327047.git.fdmanana@suse.com>
X-SRS-Rewrite: SMTP reverse-path rewritten from <hch@infradead.org> by bombadil.infradead.org. See http://www.infradead.org/rpr.html

Looks good:

Reviewed-by: Christoph Hellwig <hch@lst.de>
