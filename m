Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=46.36.37.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798404594;
	b=ef77zHDT4tNY+0vEMjQFbC15V/O6oD9XHeCJhEzzBFxtD/8P9c3HpXnI646PpuJbaXb4
	 LVqFzm0iGt3pl2MCHrMesOGMzg72glo9ZTX21HpGcJA7EW+oNZ5EunW81kepJa+B+yYl0
	 eNrWUHAjPe4JBlwkhTJq3WAPLhrn/mxTq0qWyEmT8JJhs4OV2zic2L0WAWvjS8OGjmTtJ
	 G9XOFxMiqsn2VF4EODYxZ5pX956a1yeQ8rlYq00aw3DZeSfpMukLwtO0F89wgUVy7txrs
	 K8AlzuAXLWgU3EmmcCNhw3sA8xjHW2xvCTsdtYs2QdPsNiv67uV9l0JhcNUTkcrkGSQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798404594;
	h=DMARC-Filter:Received:Received:DKIM-Filter:DKIM-Signature:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:Content-Language:To:References:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=bQlNRny3Rfrq9Ju2ztkKn1jbC7c95xyJMMlXaMJXrKE=;
	b=45KVuVCEF7g3JskIh5VMUJEUkyiaM4qJqzJunLrSIan4BTl/QEsCq425zyBBcAPdPSuw
	 mpYjyBpyoRec74wcrS2OPOgvzTuGBVe0V1vN32Hg131sG/SVL/HCTy3J3eVGji5QUaNeP
	 pan6afBI3TqlzdZoNng8kjYXa68NKyrsUjFKFbmItOn2ByW2jcnJRgczJX2RcREyJuHR7
	 VXP+gMNX1yfmNj83TPREjQE275ogKd0hoyPhcwdrNENJ4ZFOMjQzQt2+OnRamc1yc7s3C
	 JiYkbjTsym4l5V6iYakyGRaBL9FvirdLAiT65VgNngUcrme6iLO53lOWudY+wuTgBOQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=wiesinger.com;
	spf=pass smtp.mailfrom=wiesinger.com;
	dkim=pass header.d=wiesinger.com header.i=@wiesinger.com header.a=rsa-sha256 header.s=default header.b=taVOFwou;
	arc=none smtp.remote-ip=46.36.37.179
Received: from vps01.wiesinger.com (vps01.wiesinger.com [46.36.37.179])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5A90606A31A
	for <linux-btrfs@vger.kernel.org>; Sun, 27 Dec 2026 20:49:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D5A90606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=wiesinger.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wiesinger.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (4096-bit key, unprotected) header.d=wiesinger.com header.i=@wiesinger.com header.a=rsa-sha256 header.s=default header.b=taVOFwou
Received: from wiesinger.com (wiesinger.com [84.112.177.114])
	by vps01.wiesinger.com (Postfix) with ESMTPS id A72959F197;
	Sun, 27 Dec 2026 21:49:45 +0100 (CET)
Received: from [192.168.32.192] (bgld-ip-192.intern [192.168.32.192])
	(authenticated bits=0)
	by wiesinger.com (8.18.2/8.18.2) with ESMTPSA id 6BRKnP0t171480
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NO);
	Sun, 27 Dec 2026 21:49:44 +0100
DKIM-Filter: OpenDKIM Filter v2.11.0 wiesinger.com 6BRKnP0t171480
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=wiesinger.com;
	s=default; t=1798404585;
	bh=bQlNRny3Rfrq9Ju2ztkKn1jbC7c95xyJMMlXaMJXrKE=;
	h=Date:Subject:To:References:From:In-Reply-To:From;
	b=taVOFwoumZEKL1lRUajt0ZX6+gXoSIGgfQpKDUVSdvx8R9fhoGaUtSA4FM/xXHD0F
	 8ZU09qfxkbHPx5Lkf4ivQeAfrjhtguXu0tbLOkpX9gIP8jIu0NWfieXOlCG8nlYQeB
	 28g1hasElAKd7oYy0LAjiJf7U0REp65TN4KIKn8jUSMIcgUxCl9xHMFxYJr4Vu1hq8
	 oXY79FdFPCaXuCvEyGN5xJMN8oB+seiAWTZ/xvRG+h8wY9ghXSxbknueoju8/UnJ1r
	 wvisVLIlfVNaa+YUsgK+C7+24u6qemOBsBTmlbN5txR/8GS2THJcuc4EGrFJjH2Aw2
	 sRIHcJi2kKii4k/2Rf4fsb6kl2Z5LOyFHM9TES44OALlJ4kzQP9M1vtyZfmTOOkKLo
	 nUUYMPUREQkL+Gh5ozW/UYjSe2kVSSRqx8wKs/PwfC9Rq0d1elYQ8SKGCNd3M3QdhU
	 81zYat19ShfRj8rgKTons4Z/lOqmtYFolwKE8J+A7c7YPRCsf86CGkiM+NQPnt3RDO
	 r8sSh8rJKBWSh6qVQYZjTx5ZguMpIa8KnM3zff87nZL5acMhA/iqS+2+4I4Q4Hfh3O
	 x0YVodrwgxF35RJr1Gn8EHF1oL4wqID5Y9KIN8lVTOsuiG7KBksfSL7Ozv+AtOi8uv
	 k8nhxmbeEgJwbqPpJ1yhFPuY=
Message-ID: <cbbe4bbc-0d4c-493f-9be1-c57cb86850bd@wiesinger.com>
Date: Sun, 27 Dec 2026 21:49:24 +0100
X-Mailing-List: linux-btrfs@vger.kernel.org
List-Id: <linux-btrfs.vger.kernel.org>
List-Post: <mailto:linux-btrfs@vger.kernel.org>
List-Help: <mailto:linux-btrfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-btrfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-btrfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-btrfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Betterbird (Windows)
Subject: Re: BTRFS Readonly - Fedora 44
Content-Language: en-US
To: Brandon McCool <ssnova12@yahoo.com>,
        "linux-btrfs@vger.kernel.org" <linux-btrfs@vger.kernel.org>
References: <918790271.3339738.1798404150939.ref@mail.yahoo.com>
 <918790271.3339738.1798404150939@mail.yahoo.com>
From: Gerhard Wiesinger <lists@wiesinger.com>
In-Reply-To: <918790271.3339738.1798404150939@mail.yahoo.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Hello,

After RMA:
Have you tried a newer kernel version with newer btrfs version from 
.e.g. Live Fedora 45 boot device and readonly mount?

Ciao,
Gerhard


On 2026-12-27 21:42, Brandon McCool wrote:
> Hello,
>
> I have a file system booting into a readonly state. Troubleshooting to date is detailed in this thread:
> https://discussion.fedoraproject.org/t/dual-booted-nvme-fedora-44-read-only/209011/14
>
> Ultimately, I have a Samsung 970 SSD NVMe that smartctl says is ok. But have parent transid verify failed and IO failures in my btrfs causing the readonly file system on boot. Memtest86+ reports that one of my RAM sticks is good so I have only that one installed currently.The bad stick I left put. My SSD is backed up and ready to perform a --repair if prompted to. I am also willing to refresh my Fedora 44 OS.
>
> Thank you.
>

