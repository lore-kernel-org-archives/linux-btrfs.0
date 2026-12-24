Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798148963;
	b=OWaa1G3VpFf3X6NrT6mnpXSKyC5TKzsP3CQVEfEn3SbeUd2H/7OTDENAzWcsBJsbKA7z
	 bn1CDTXd3XrgfE+tUOQT9jxzd4YwoOMHws6lIAkAUWek5Ree6y+XBjBiZBt0POUJzXGru
	 Zl3v5E7YwjYtZZ58ixrdZB7CGH3sEdfGQX++DsnHFSBku59HCAk4sa2iqCWUwh70WNznS
	 Oa7CPNpz/cEqHOzmQPfzv9gcdFFL3z9FIogWVTtCgDNk9mbXsrbqoolZULquYwAs3M2t1
	 zJnKovmr2yGAWLxyA7qxF87MQWNI+4NciXymufew8LNjWqmZv1FF7HYtAojU7E256Hw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798148963;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Sender:Message-ID:Date:
	 MIME-Version:User-Agent:Reply-To:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=/rR2UNtZPJBSvKizZus3nloe4n4PZznP3QE7DIYKRT4=;
	b=yZ8CC0lA8d9x5SWj4idUQGJ/5XQHQ1dA5QkgzXRGQ9SiLOu1fDtZne2OZb9I3+i0kcGz
	 PA0sVoHFMtYwgV4lc/wMlHvWGKqR73pCLOAwYI5j5hVTyiGp9vQLm079a2SlDkZgjv0Lx
	 oVqlhoPKCFqzyKl45gXUcQx5KHjxpmlfOh3WrHxtURIGFhSIXbtblStui0dH6IQnLVkiC
	 KZpM4olBpJhp/kDoJvdXHw+EG+jr3cJO2XIHMU13McVQqER3gwYEP9TcaDhLMmq+h9XBz
	 UkfdOCVKYTRHPc7KomWeaV5lsnS4epvb1Vv2ozMV5jTvOuOtE3lEjZ/cfdqEw1FywAg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OVmQy13L;
	arc=none smtp.remote-ip=209.85.218.53
Received: from mail-ej1-f53.google.com (mail-ej1-f53.google.com [209.85.218.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7834606A320
	for <linux-btrfs@vger.kernel.org>; Thu, 24 Dec 2026 21:49:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B7834606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OVmQy13L
Received: by mail-ej1-f53.google.com with SMTP id a640c23a62f3a-c559930c761so402356966b.2
        for <linux-btrfs@vger.kernel.org>; Thu, 24 Dec 2026 13:49:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798148961; x=1798753761; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:reply-to:user-agent
         :mime-version:date:message-id:sender:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/rR2UNtZPJBSvKizZus3nloe4n4PZznP3QE7DIYKRT4=;
        b=OVmQy13L2JBqfcisoXwKTHNCC4qzJEhL+AadQOQ1oUwqccC9FQ7sYtLx0leBzqU67E
         cdlqupp8VaDHaStGetdY8TaLvzvNEhqVgidAFPk2aMa7fZPBkdH/hfCkRsspJmQ4/iWJ
         SdryyTlQpeXGUBbNLhE71eKnnHr7VPN7n/wUZeUX4gXwfJ2iqKf9sYghpqCTIWM4tjj3
         5wrSTWOkHAcS5BtzNx0BTEYAUvA4rMjua4BEgGH9u46lQ8UxM2N/fYfn2wLDsthtv5jB
         2uJsmr0N+SBmhyDYJRX7bnkaiOattaXl5oArBOX/OOuQQQJCw0Xs6oyVz7i8PG97dtTB
         KUEg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798148961; x=1798753761;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:reply-to:user-agent
         :mime-version:date:message-id:sender:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=/rR2UNtZPJBSvKizZus3nloe4n4PZznP3QE7DIYKRT4=;
        b=wpE73pJYoqbFGY3xii8S4RJK3Aa3GJmob3rmWimjBzrE+8aLoInDzlzNp5NZLDGpF0
         OhxtpXzew4DYUcM2UM4UfEJn7b7q3p6j9Zpg6/svgTeDlikTyzz/wQA4A+5/2yhyOgWr
         EXo/UqQzmB1+11kJKWCHLOFrfY0asYsVhcl6kYPvQ4He4Uy/BiGnOy/7IO3ieMIoo0PB
         T63NBoex+KiyZwcvrobrXrUdJwXRqFsYBq2EPm4YES/QDWF10liaMenrbOTDClC8bHSQ
         zAAVcdIU5rkHOB4NYd8mh8nN/c9IDobSsLLnXYb/feIUQQEl/r2gTJSy3At9uxFKEpbh
         ieIg==
X-Gm-Message-State: AB4q+uGIn7ym2g6npPoW6GaDHKc0mF0MBNKefv/ccoWPqQDrDflTJcdl
	etgoXxHKVEXGnBDToG+M34q0oVCIre/wu3i7IkRBIGF8+XYjhy0SUyR7
X-Gm-Gg: AZFdTZeh6ZbXugr3Ei9a9ar53l2Pqxk3kQk2o21oriSRrEEi7W4Z6JXpwf1LsMmDCJC
	bX/zHnq8z9LlYb/rIS4Z3h5D18pgV6wjYKuBqeNb8coPWOGO+2oYwlN+poAx8MkrdrYfV4+uJoA
	tZkz0La/mVrf8MCgSHtu/TZ/5JdN1brPGcwHyRvuQH57/MJG6+Fgn+jC+SaHrSMs9Uez3yDum51
	BaMxw/1WYc/aqPDDWLgdont7okujPldIA4NOIugLw9IZ5roiusJijE/NkwD03Pjz27mQRzDPIft
	D6KDJs0Jsm8+3jYXipOSt4l11wvIeVzi2TLPtXWkJB3959z8927v6ikQDBBgVtvQsvCQ4CCLK41
	biqfmdUe8SshPyX9mE+QicTRtY1biKWGTx/Hzu0bRCZBoAeWxc5frrFUChY016Wk0F2Rxn9WRES
	CcyvmjtVHENp1XwIYxCTJI324K55bP3EvQaCcjEuUL8GXpVLzXDBsR8wjojdfUOKzV2q0et5v0v
	EzLkMXH9eBW/mry7XRFNG7A5FWUiKB91akZ4LGLX2DqKbwUF8NcLpLvu4s6g3TnUdhgSJCRb+eF
	BJ52QAnec6CiYALOWNXg+WPhSe6B8wXLaVvRT0c7YpGdV2l0hS8zCFQrc8oMAsPVLyOtPsQw5l2
	yVplocMrlT9eY
X-Received: by 2002:a17:907:728b:b0:c55:e789:18b5 with SMTP id a640c23a62f3a-c59ea82730dmr579214966b.29.1798148960948;
        Thu, 24 Dec 2026 13:49:20 -0800 (PST)
Received: from [10.6.0.3] (17.51-174-230.customer.lyse.net. [51.174.230.17])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a6376e8sm475941766b.58.2026.12.24.13.49.19
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 24 Dec 2026 13:49:20 -0800 (PST)
Sender: Torstein Eide <torsteine@gmail.com>
Message-ID: <bf779328-24c8-4070-8f8b-a6bf0ed55c65@gmail.com>
Date: Thu, 24 Dec 2026 22:49:18 +0100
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
Reply-To: torsteine+linux@gmail.com
Subject: Re: [PATCH 0/6] btrfs: test RAID5/6 P/Q after a device replace
To: Qu Wenruo <quwenruo.btrfs@gmx.com>, fstests@vger.kernel.org,
 Christoph Berliner <caberliner@gmail.com>
Cc: linux-btrfs@vger.kernel.org, Zorro Lang <zlang@kernel.org>,
 Anand Jain <asj@kernel.org>, Filipe Manana <fdmanana@suse.com>
References: <20261224-btrfs-raid56-replace-tests-v1-0-297c2ded347d@gmail.com>
 <e77b24e2-1936-4162-b431-e6cca568d89b@gmx.com>
Content-Language: en-US
From: Torstein Eide <torsteine+linux@gmail.com>
In-Reply-To: <e77b24e2-1936-4162-b431-e6cca568d89b@gmx.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

Den 24.12.2026 22:45, skrev Qu Wenruo:
> 
> 
> 在 2026/12/25 00:00, Torstein Eide 写道:
>> After a device replace of RAID5/6, P/Q can be wrong for the new device.
>> Nothing reports it. The loss is only seen when other devices fail later.
>>
>> These tests read the files with devices missing, and not after a scrub,
>> because a scrub repairs P/Q and hides the problem.
>>
>> 373-376 fail on btrfs for-next. They need the next version (v3) of this
>> kernel series, which I will send after these tests. v2 is here:
>> https://lore.kernel.org/r/20261223-btrfs-raid56-replace-parity-v2-0- 
>> d994f401eff9@gmail.com/
>>
>> 377 is different. It passes on for-next and fails with v3. If the old
>> device has silent corruption in a file without csums, "replace -r" puts
>> good data on the new device, and a later write then copies the bad data
>> over it. There is no fix yet. The last patch can be left out until then.
>>
>> Christoph sent two RAID5 tests for the same kernel series:
>> https://lore.kernel.org/fstests/20261224115438.876450-1- 
>> caberliner@gmail.com/
>>
>> This series does not depend on them. It adds RAID6, "replace -r", a
>> canceled replace and an old device with read errors. The test numbers
>> start at 373 because Christoph's tests use 371 and 372.
> 
> Can you coordinate the test cases?
> 
> You two have very different styles, but the test target are very similar.
> 
> Furthermore, as I mentioned in one of the review, I'd prefer more 
> deterministic and minimal designs, like the existing RAID56 repair tests 
> that has everything done inside one full stripe.
> 
> I know some will not fit, e.g. canceled replace, but most of your fixes 
> should be detected by those pre-determined layouts.
> 
> Thanks,
> Qu
> 
>>
>> Tested in a VM on btrfs for-next (67ba1c63e68b) with and without v3.
>>
>> ---
>> Torstein Eide (6):
>>        common/btrfs: add helpers for RAID5/6 device replace tests
>>        btrfs: test RAID6 P/Q after a device replace
>>        btrfs: test writes to RAID6 during a device replace
>>        btrfs: test writes during replace -r with preallocated sectors
>>        btrfs: test a RAID5/6 device replace with an unreadable source
>>        btrfs: test writes during replace -r with a corrupt source
>>
>>   common/btrfs        |  97 ++++++++++++++++++++++++++++++++++
>>   tests/btrfs/373     |  84 ++++++++++++++++++++++++++++++
>>   tests/btrfs/373.out |   2 +
>>   tests/btrfs/374     | 111 +++++++++++++++++++++++++++++++++++++++
>>   tests/btrfs/374.out |   2 +
>>   tests/btrfs/375     | 147 ++++++++++++++++++++++++++++++++++++++++++ 
>> ++++++++++
>>   tests/btrfs/375.out |   2 +
>>   tests/btrfs/376     |  99 +++++++++++++++++++++++++++++++++++
>>   tests/btrfs/376.out |   2 +
>>   tests/btrfs/377     | 133 ++++++++++++++++++++++++++++++++++++++++++ 
>> +++++
>>   tests/btrfs/377.out |   2 +
>>   11 files changed, 681 insertions(+)
>> ---
>> base-commit: 51346b3cce8c5a8b60b1ad890fa8773b558d0369
>> change-id: 20261224-btrfs-raid56-replace-tests-976238acc634
>>
>> Best regards,
>> -- 
>> Torstein Eide <torsteine+linux@gmail.com>
> 
I will take and mail Christoph Berliner <caberliner@gmail.com> dirrectly 
and coordinate. before sending a v2.
