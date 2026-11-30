Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796014563;
	b=CArb/JIRgTAK7eUO2D8AfByNjsZjMfzFC7gquBDeVSRBYZyJoP4uKsQeJOD0glLAXUe5
	 gDNrXJtjjzvUMDK0W4CGe7EEf7c12rt5TCLTH2ebImOdXRdiMGLwy+Xecu/1hz+u+WrXu
	 nswyClh8qRXMv5NTxESL7GUEcBMfuDemraPDxPpy/Ge2flHP6WoYGtDHeQjajj/jIh+V8
	 TZ2tWHSWFLrzzKC8roeMBd6vlyd6VtuiTrMvf6XQmRToaNPdIrC/P0Bhp+47SKSXKNMi/
	 d+YcpqVzp1HyYuLQ0iGvsmtrPYiEHS35kMFq8LpDg3Blyg92vv98P1fRg0Z/yFscFBg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796014563;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:From:Content-Language:Organization:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=ncsv3xBD+huGyXfMw47QhZVqxBB0fB54BGMY2n9CP9k=;
	b=ua+il9mCEzyh7J/8/3qOx3Q76QBhPyygiVRH488sfBtvOxiwcQvk9ZRt1HkMCHf7bmXR
	 ougENVHa5tbnGP6ZQ8klOUxy35MLeZriHgL6x8VI2NK+9MYv87GTz5PzodojmiWH2UmUW
	 gjd1kKcMRT5PiZA4kOIndiUrM9J8dSaxbf2UFK/JFeolzipx7wPd4d25uDWdylHcCho16
	 bBHw0jeeibiKSN+84Ik5tuZKQlKy6g4ypy06NQm31c/MAlqOc0kFlsNytBkErdEwjlnKE
	 5n31YsVQHkNRog0PzEe/pxz2o/6JNblw8122S04f1BkmxO5lVRCpNNnFaRSlxYH1Pow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Iujj5pv/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B670606A31C
	for <linux-btrfs@vger.kernel.org>; Mon, 30 Nov 2026 04:56:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Iujj5pv/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 51CB71F000C1;
	Mon, 30 Nov 2026 04:56:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796014562;
	bh=ncsv3xBD+huGyXfMw47QhZVqxBB0fB54BGMY2n9CP9k=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=Iujj5pv/tc3Qun/XQeeS7G8bRVYdqznyz4xA7tlfCCw8OSKaqjQGFWwiw3sXGZNvZ
	 QyDyYqyUOGbIM/vod6gMDD+dAVLryP3Hc6GNuEuZCANmuhj19a7VMgZzSFtZAIP6CT
	 uJpnSzoQUb7Epi6JTcwfgrpV/at7BZmqv4R+TTlko0W4+yADe3eYJO+kgPMSS2b5y2
	 DG70H2zqgUUdFTIEiNWMnpyTNMX1oKQivRKG2OeRr/Csb6qt1wfrReXkuN2fPDPVeR
	 ZEVTb6/dTMRBhnnFsotiV7eqz+rI2bT62t4Y42UgeD00qTosORTCtEAZ3CnINy76mD
	 obpyzsXqUXLsQ==
Message-ID: <f098cc03-01c1-4756-90e0-38804c72b5bc@kernel.org>
Date: Mon, 30 Nov 2026 13:55:59 +0900
X-Mailing-List: linux-btrfs@vger.kernel.org
List-Id: <linux-btrfs.vger.kernel.org>
List-Post: <mailto:linux-btrfs@vger.kernel.org>
List-Help: <mailto:linux-btrfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-btrfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-btrfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-btrfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 1/5] btrfs: zoned: search for hinted block-group in
 prepare_allocation_zoned
To: Johannes Thumshirn <johannes.thumshirn@wdc.com>,
 linux-btrfs@vger.kernel.org
Cc: Naohiro Aota <naohiro.aota@wdc.com>, Boris Burkov <boris@bur.io>,
 Filipe Manana <fdmanana@suse.com>, David Sterba <dsterba@suse.com>,
 Josef Bacik <josef@toxicpanda.com>, Christoph Hellwig <hch@lst.de>,
 Hans Holmberg <Hans.Holmberg@wdc.com>,
 Wilfred Mallawa <wilfred.opensource@gmail.com>, Qu Wenruo <wqu@suse.com>
References: <20261127150601.803290-1-johannes.thumshirn@wdc.com>
 <20261127150601.803290-2-johannes.thumshirn@wdc.com>
From: Damien Le Moal <dlemoal@kernel.org>
Content-Language: en-US
Organization: Western Digital Research
In-Reply-To: <20261127150601.803290-2-johannes.thumshirn@wdc.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 11/28/26 00:05, Johannes Thumshirn wrote:
> When searching for a block-group to place to allocate data extents from,
> honor the hint passed in if the hint falls within the range of an
> already active block-group.
> 
> If the hint doesn't fall into an active block-group or the hinted
> block-group does not have enough available space left, fall back to an
> avtive block-group that has enough space left for the allocation.
> 
> Signed-off-by: Johannes Thumshirn <johannes.thumshirn@wdc.com>

Looks good to me.

Reviewed-by: Damien Le Moal <dlemoal@kernel.org>

-- 
Damien Le Moal
Western Digital Research
