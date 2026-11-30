Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796013831;
	b=k0J44UxinfK7o7yuSKTJ6h93Aug3xVISTjO0IxfG0QHVcEYB+RF+yRWLsunrvCmAcqEj
	 XwnULkkEs9DCoONChmJu07ha/avrqzCLS59whfGLdGrowlhk+DO9bIR4ovcyzGlH12Nt/
	 guAnYs1/qxcK7T9aSa1J8br1Zi29f7jYvWIDPFY7UxsR5PS6E/6rFD7byhZqePkzqNyLE
	 5GdlRnlB3DMFLkdUG0781Ol0AQxMV2UAfLMjSYKlZn4wS7rtl5fj9NVmLHVxDCmLJ05b/
	 l0dA9DXOvcZ5UtThzDiQLfg4Ly3niDkClflNhOb0ssCk8gSsd5OtrS0Nzo+ZB09c9dA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796013831;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:Autocrypt:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=jMvzfQ8m08CgOR1vBefPrFYYe7gwe7TrXWiVQUHBzIY=;
	b=E1MvAIAsPFnNQED85r8HDq5a16SA5aQPOeGNXvatmuTybt3M4MsKWmse6aGv0yl5d+9q
	 fdVPICK0QmqX8hIe7b0eyAkEFtbA0ZlFWEFS14cxzA5PWQ/gLeNnd89ABnlkPIC+P8/0l
	 QYcUSn+9HA+vGkJaCp82HRuOYhbBokkP/RPgidwmqHx5+tjOjTwzAESyFIQlmtgaCwzIK
	 DJeyxADo68Whh7NCEabpE2Jpf9Ct8kJX2F1BgjAkdB+RVYZF7KmEp+Zf8cP+sB24xlwrL
	 U2YEEmhIU0MejkARLbzXDX/DOliM9nLHf6LEdHzobuJ/DtAMl9Lm6roxClJSZ/QzPsA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=bobpW3xS;
	arc=none smtp.remote-ip=209.85.208.51
Received: from mail-ed1-f51.google.com (mail-ed1-f51.google.com [209.85.208.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE918606A327
	for <linux-btrfs@vger.kernel.org>; Mon, 30 Nov 2026 04:43:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BE918606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=bobpW3xS
Received: by mail-ed1-f51.google.com with SMTP id 4fb4d7f45d1cf-6b8a2518f7cso11697571a12.2
        for <linux-btrfs@vger.kernel.org>; Sun, 29 Nov 2026 20:43:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1796013829; x=1796618629; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jMvzfQ8m08CgOR1vBefPrFYYe7gwe7TrXWiVQUHBzIY=;
        b=bobpW3xSfTFdvW28zygnM8SfscQGn6kP/hoOfclUMLSkqaQRErOht7ZjXgmI9AFMDx
         csXbYTPLtSq5rtUmWjOlsfeqe6Au6fcvqBIa8IUxV3OlUZ0vV2yU1Cjjxk/+5BEEoTQa
         Q4jPZV+uhmr2EWXtpvsYDxHm1tLhNOhLfTea1mbnDulczY8SoDm7haox2bCHILJHz6CV
         WVw19iBYJA/xRGRmZPRM8zuS9PSWYyM9p07JcFPhqaokJ9FqapeabPZVkNg3nrHfGqMl
         KNx8PafwCJjgRH2cjeTyDA5ov5cSzdeWZ361Mb5vZzdzwb3ecMjq8ZBFeC9hztSlxVeJ
         OJZQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796013829; x=1796618629;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jMvzfQ8m08CgOR1vBefPrFYYe7gwe7TrXWiVQUHBzIY=;
        b=Yu58J+iX6rXPYbKByjU5ZTucP7RQtW/XV4GMstkA+4OSBclnhvQl60DDvzWMd/762D
         VoFV6m3/YHjHHSDkx3Vu/gYZRXs1Jx+5TAdP6TDU/gPpsgpjKME51f790VDynWasrkBi
         WBGGXB9uG5u2YhIfXkQ+rSkwM29AXg8Fn+T5mcy2vw9yBESLhDjeuonSizfX0MSsapfJ
         6zwXC1fMH8a1Yp9BqoqlMXo8dXM9WvV0UD6IKVHyagEBZlv+EdJVzz20r28blebmijGU
         2eqtHfZpYm6727HP/Ay22dvpjghtKnWbHF6Rq7FncRipQzCs3Gikcbpt1rHOfqCMiEk1
         XyZg==
X-Gm-Message-State: APuU4Z9dgTyZ0LMBSYR3wrHqma0iRKFfM6IezgvMZY7Vb1JxvRu0tfwi
	Lmr+Gru6z2Gn8+Ji7v3nhwqe7eee3dmEaP9JOy+yOat5l9bMn0m/dXM18yMqgIIQa0Q=
X-Gm-Gg: AZFdTZdtoD03SZ+7LXh2mW0+o1aotVermMgCACyyuX5k3zLk3RfIm1YdLAIj9JGroti
	BZicYyWzh9b1ZOV0uoFeHEsAazG0MBlSdUwESEDG0EotHpQ29gfNZGtqyKVJ5imDM8xB2HFXd+n
	x4S+QcBW9Oq34KD6blzZOKcVXlakFHyJerFaFMob36FAUSRSqrXcayKyjxerE31FmU+Vo4xnWUn
	PP21YQVBteJfzCPkzrEFsuTmXHNj5HR2E/bM/A5b7/QjuRTn1VBfXKvHNyXw2mlYNi06RENUIkB
	E6nDEL5BGth9DFdSqR8M4Hfqa381RIMbIJ+o1+vSa3M8HaGFPEdKhZz9lrC/uWVTnS0WzloChzP
	5eYiQgtmUtTzgWbJr/b/gH7H5sKDNMsckPM1GtDWyqNAI/MJ86Qk7Q8kyCPgjwi8GZIncU7EXpv
	9b8uXcCEDjN580im0AJTIeMh0dq521CIsZO4n9nb/wrpNKSGdXbLgX99iI3D3Lzg27QCqiusllQ
	52Yk3IWKUn3h10VRKYoE9bQGbrEJd67OiJbhaJG6Aan7qitlb6WpLbYBx/vtdzpOMqGj+iaJ1EZ
	SKkoElxQJtFaF1Led8/SpUcJnYmvHjb49IRt9m7JUdYJ
X-Received: by 2002:a05:6402:1d4d:b0:6ba:d1e3:17a9 with SMTP id 4fb4d7f45d1cf-6bad1e31cf4mr16578577a12.22.1796013829099;
        Sun, 29 Nov 2026 20:43:49 -0800 (PST)
Received: from [172.16.0.229] ([159.196.52.54])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b41ad48786sm50123267a91.9.2026.11.29.20.43.44
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 29 Nov 2026 20:43:48 -0800 (PST)
Message-ID: <4f9e5037-58df-4d03-9986-0baebd957cdd@suse.com>
Date: Mon, 30 Nov 2026 15:13:41 +1030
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
Subject: Re: [PATCH 0/6] btrfs: trim unused space when relocating data extents
To: Ismael Luceno <ismael@iodev.co.uk>, Qu Wenruo <quwenruo.btrfs@gmx.com>
Cc: linux-btrfs@vger.kernel.org, David Sterba <dsterba@suse.com>,
 Chris Mason <mason@kernel.org>, linux-kernel@vger.kernel.org,
 Anand Jain <asj@kernel.org>, Filipe Manana <fdmanana@suse.com>
References: <20261129133125.3293-1-ismael@iodev.co.uk>
 <945b0a58-b806-4f97-a685-70387235b9c8@gmx.com>
 <20261130022002.541bd6d5@pirotess>
Content-Language: en-US
From: Qu Wenruo <wqu@suse.com>
Autocrypt: addr=wqu@suse.com; keydata=
 xsBNBFnVga8BCACyhFP3ExcTIuB73jDIBA/vSoYcTyysFQzPvez64TUSCv1SgXEByR7fju3o
 8RfaWuHCnkkea5luuTZMqfgTXrun2dqNVYDNOV6RIVrc4YuG20yhC1epnV55fJCThqij0MRL
 1NxPKXIlEdHvN0Kov3CtWA+R1iNN0RCeVun7rmOrrjBK573aWC5sgP7YsBOLK79H3tmUtz6b
 9Imuj0ZyEsa76Xg9PX9Hn2myKj1hfWGS+5og9Va4hrwQC8ipjXik6NKR5GDV+hOZkktU81G5
 gkQtGB9jOAYRs86QG/b7PtIlbd3+pppT0gaS+wvwMs8cuNG+Pu6KO1oC4jgdseFLu7NpABEB
 AAHNGFF1IFdlbnJ1byA8d3F1QHN1c2UuY29tPsLAlAQTAQgAPgIbAwULCQgHAgYVCAkKCwIE
 FgIDAQIeAQIXgBYhBC3fcuWlpVuonapC4cI9kfOhJf6oBQJq3ujyBQkUpLw5AAoJEMI9kfOh
 Jf6o8OIH/0mqW+TQM4m2x3hCsnK+oB4yJH1qnGvIhFF/Lhs48wI02sGh6/4aA0hkCDfd9LHQ
 +ci4FUepZ9y4VS01+oIExbg/8ytzGYTzLtb44jK2GBOBVSJkMiha6jp22XFt7WUkT/tvbreu
 WWdGsaJIRQaZChy7xsMI8lqQ2WdmluZJ4LT0wD3l/l6QU1ZseMGySebdY9sVOQEOJNV7Qj92
 /KOAFNmeZshV/qDI8Iw1RTs6TvLqCcqmlZLCmJkYSVhT1RonWRren8xIRcFEgMe004IDnt7V
 qdQhk/nhTS9x9MBAhMRl0TTE1VKDLvVALsud3iZLrmmtYvwPApzGJk052f0m28vOwE0EWdWB
 rwEIAKpT62HgSzL9zwGe+WIUCMB+nOEjXAfvoUPUwk+YCEDcOdfkkM5FyBoJs8TCEuPXGXBO
 Cl5P5B8OYYnkHkGWutAVlUTV8KESOIm/KJIA7jJA+Ss9VhMjtePfgWexw+P8itFRSRrrwyUf
 E+0WcAevblUi45LjWWZgpg3A80tHP0iToOZ5MbdYk7YFBE29cDSleskfV80ZKxFv6koQocq0
 vXzTfHvXNDELAuH7Ms/WJcdUzmPyBf3Oq6mKBBH8J6XZc9LjjNZwNbyvsHSrV5bgmu/THX2n
 g/3be+iqf6OggCiy3I1NSMJ5KtR0q2H2Nx2Vqb1fYPOID8McMV9Ll6rh8S8AEQEAAcLAfAQY
 AQgAJgIbDBYhBC3fcuWlpVuonapC4cI9kfOhJf6oBQJq3ukKBQkUzDspAAoJEMI9kfOhJf6o
 SNsH/1ysUWOKmzY0rGS3ZdS61QgqMGhSWD/EJ4UiPw+xO4l4+GtX0fOAqxqsmBKqje3vyhBa
 Z5o/1Y+gNiN+E6RBcSz4b1TAd78sQ2bvT5DWOvBjeeVxHdiuQMIn4S8xk5ZpySBw5ifjoiuL
 0M33UVtJOzM8yfAeL+d/Rp4leJw72SutjkLyZTG/gJIp4pJGD/kFHn24OLL0IxEcO0gOekNZ
 os5e1R6jAJ2ILk7+MDnvU8wXHcCiVzuDhJLI1tih1uUIE50muHQJWbYuVBbdJeu8WlIDDssx
 UOCxLylNG3gDXV5MhLubPTOpp9OiFc/XC37nvkgEcrlmlOFBv4/NJCbECpo=
In-Reply-To: <20261130022002.541bd6d5@pirotess>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit



在 2026/11/30 11:50, Ismael Luceno 写道:
> On Mon, 30 Nov 2026 07:30:17 +1030
> Qu Wenruo <quwenruo.btrfs@gmx.com> wrote:
>> 在 2026/11/30 00:01, Ismael Luceno 写道:
>>> A data balance copies every data extent whole, including bytes that
>>> no file references. Those dead bytes stay allocated, and an
>>> overwritten file keeps its old extents until every reference to
>>> them is gone.
>>>
>>> This series copies only the referenced bytes. For each old extent,
>>> the referenced ranges are collected and laid out in one new
>>> allocation, and each file extent is remapped to its own range. Dead
>>> bytes are not copied, so they are freed with the old block group.
>>
>> Won't this introduce extra backref walk during relocation?
>> That can be very expensive for heavily shared data extents, meanwhile
>> may even not result any space saving.
> 
> The data copy seems to always dominate, I couldn't measure any
> meaningful difference.

IIRC the problem is that, now we will need to hold a trans handle to 
iterate through the backrefs of one extent.

Previously we only need to update the reloc tree of subvolumes, and that 
can happen in multiple transaction, so it won't block future transaction 
for too long.


But now we can block future transaction when doing a huge backref walk.

There are examples like doing a million reflink, in fstests.
If we're relocating such extent, I think it can stall the next transaction.

> 
> I'm looking into how to optimise this, though.

Maybe something to fallback to the current solution if there are too 
many backrefs.
But I do not have a quick and reliable way to do that.

E.g. if you just check the number of refs, it can be wrong. E.g. a 
single backref pointing to a parent tree block, but that tree block can 
be shared by a lot of snapshots, thus can still have a lot of roots 
referring to it.

Thanks,
Qu

> 
>> But sashiko is already reporting 9 high level problems and 11 medium
>> level bugs, I think you would like to get them addressed.
> 
> I'll look at it and make a new submission.
> 
> Thanks!

