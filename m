Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798294793;
	b=v8JQrPmjpJ4vMIXX5x37VMsRAUStLBzr0ViwvQD2fwfwsou2g+SxdGdKiBdc1CEjHJEy
	 a85aIxV/oJk5EJbJIC7ajgCbX7LMH5kYs59rjJfDL3z6HzFvBi5VoeDeFNZW/2ERbW0lA
	 Pgx5Ak0zJg0wgsX97RVrVq8Ttw82uSpxO0cYbm3PF1z1Qdn8yfnyvxZVBAyZlQxUBE48t
	 U6vEteibQGrwT1j18sJGjBlK2LWYt0xtE5uW3U8iUWNODMXfPyOecClca4jbC0Py3qUTx
	 aYZNfc1vuRB4xYEBMPGK/MM9nxxjr8KN2yufRJTgApPhgbFdWXPYF3d6Bdt8aQTB+Sg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798294793;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:From:Subject:To:Cc:In-Reply-To:References:
	 MIME-Version:Content-Type;
	bh=am52CeVCvGk8zkIr3quZe9Oi+tIOaoVvnGGpljTsjJ8=;
	b=2N40iGBX3yGZWo2XWvZRTUEMvwCAIYtxX1nJjZL3pVDAPG2VNs+9xYeA6Bu2o6I2Wi1p
	 XstO5CXrklgP9t0UCYe4ScUz7ZvepIV4E79dRlF4iRwQJsEvg8yvwmK/756mo12nEQcNH
	 DiEXntpCtWUoUkCxl9QXIyg4BnerxHmrB/E3RHT6NWM6yxo2jyNlOBKd2Ku/+y8eIkbnA
	 rK1Z33NDtslJDM5ZrDmZrOzn+rbA0BBSJQrQbuhB6W1BNGqp9Q/nAd+d5JwpnXIzbcTy+
	 832YqHDgeXl2vAP0+89p/yg1YLHI8LEF3/rvT07Y9GAu1VLHMVqIaKm5Yd3NDCY3e7A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=t4NvT6Vu;
	arc=none smtp.remote-ip=209.85.214.174
Received: from mail-pl1-f174.google.com (mail-pl1-f174.google.com [209.85.214.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17003606A31A
	for <linux-btrfs@vger.kernel.org>; Sat, 26 Dec 2026 14:19:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 17003606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=t4NvT6Vu
Received: by mail-pl1-f174.google.com with SMTP id d9443c01a7336-2f715e64388so25070565ad.0
        for <linux-btrfs@vger.kernel.org>; Sat, 26 Dec 2026 06:19:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798294792; x=1798899592; darn=vger.kernel.org;
        h=content-type:mime-version:references:in-reply-to:cc:to:subject:from
         :message-id:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=am52CeVCvGk8zkIr3quZe9Oi+tIOaoVvnGGpljTsjJ8=;
        b=t4NvT6VuWxlUzUzluZzX3H4eYrXof38f7OtOTlhBGpUK63HZwHf8vNCHd9kMiNi5sk
         X2j85k5NHryf4tK1ZFZhSlngv/2ox+z1ChGraHWrT61FLXRbdJHlxomwVBCHDoTR35hD
         hlSz3w8eBWCzEtL+b4g9+VYOiJB8YP5eZGUYEithG1P4bpht4/5UpwFePrv3VVkbFFlK
         EC0t25ovr3yWvEQz608m7+njOT9wDIYoTRog2QRC34zOVSd+qY5zz5wWeG/WHxsQBH3F
         tWAuGb/npbNyvvwyStYQU/odPGnhKLMCY0VYF3AB3X4ozC0/vqHxjRVzSjNEDdJm68Np
         r+6A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798294792; x=1798899592;
        h=content-type:mime-version:references:in-reply-to:cc:to:subject:from
         :message-id:date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=am52CeVCvGk8zkIr3quZe9Oi+tIOaoVvnGGpljTsjJ8=;
        b=m1RfALwJzTmRauxaPWDKpAQo7ai1fBl5SVVhP1C6m7YX0kzN/WB6rZFEOZilSxMcBy
         4u/0sHnsEQejcnxD/XFv9IIp20edzWfTA2aeppoi4NQIvLt6I6LowfY+tA6Ehqg4Qby2
         r9P/CIzuBe8zQXNYp8zIZ3iVWxYQu3ubDO7OUxSt4+peCKSR1yUf3JJENeavGo+Bsxna
         3wXJtWKglnZgEMUOhG3ByythD4Z+NP5rKe8SoHmRt8S6mgg5e3biURz9znQAwtx0NiuU
         +5iEJ9z81NjlnRJ2ECMqr0c+9w9e6ftmLN/nxWFnLxve6ViAR3s1LjZiejg8k/F2YDlq
         VlAw==
X-Forwarded-Encrypted: i=1; AL+hErFQOVSDFbfhmHXnh07sMgQTPgAUveJ31yhJD/ZyMNlzH0HocbooeaV8Yek64l/bSEjBOKclguRg4Jcflg==@vger.kernel.org
X-Gm-Message-State: AB4q+uHm3MHChnKW4avXrIU9jRqXDLG9GW0sJPqvAagFavcoNDqQcE+x
	cT5DbYxhZIpU/pIyCRIBVYhsNMCG5+TJuhiqyjNLs9m0Xnuoo7DsxdLXyfkAOIGI
X-Gm-Gg: AZFdTZeUmYoQPvT7YTEeyouC8mrqtTJkyHsGib62mpPm5cVDYTELyCh2YBYsu5a+LOA
	BfOLran7NJfZ6ZPzt4MVOhIf0glW59bV8NiLk8e2N4/LjwinUDu6lC+rZewANbmKtcEFzKIFnvC
	btgvWeBKzv8d3Lc2xm8XdjWpRcJK05QG5DgMG5m2X4KELtrrZ0wIiuRB8AHkLNwzmfvQCM/MRdG
	uHtyEQ27Y0314ZlMvs37oWY/edRGcugQTr2uOf22Pjbao+VvMHUxPIisy6BTO941+94SbZGOmix
	xPHnOD9NiqrfSy7KplpNkx/6rVY3my94tva4RhX8QpRkmn5CElUryUTcx+QjfnRXY1LlrEGze0Q
	vqrumVWPjNwGq5W0Z8JXQtJacp0gfsyhZ0lMF0IfphVEdsHuBes0IDQ1iPBQSYafsGPQYBhS3Fp
	A2tsOGGYlCKP5Otzioiz3trQLC9iXEnzVYodAV+ACEt8d/9Oswf0q9JEgIPaCMgJ8oPOKhDkfp6
	lLOhBTmADJk9niQVouRubTLmYGoX4y7CnTmlhIUtQz12raxk1QgRluEhUT5qt6VaAyntTrCTU7o
	MRIkmHW75/PZW8/KK3WJFLO3YPAd+uxHsEWadrm2mX2+1YJ0628kY8pWkX8fHJzzpGtBixWvLmt
	6aC0=
X-Received: by 2002:a17:903:1a03:b0:2f7:3e99:5b52 with SMTP id d9443c01a7336-2f7722fee74mr125467495ad.49.1798294792210;
        Sat, 26 Dec 2026 06:19:52 -0800 (PST)
Received: from localhost ([154.192.225.20])
        by smtp.gmail.com with UTF8SMTPSA id d9443c01a7336-2f58a52a056sm149111095ad.69.2026.12.26.06.19.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 06:19:51 -0800 (PST)
Date: Sat, 26 Dec 2026 19:19:45 +0500
Message-ID: <afba7b0a0d030b76b3cb5fc6ee2037b4@gmail.com>
From: Umer Saleem <umer.saleem.lke@gmail.com>
Subject: Re: [PATCH 2/3] btrfs: scrub: do not rebuild healthy data stripes for
 replace -r
To: Christoph Berliner <caberliner@gmail.com>
Cc: Qu Wenruo <wqu@suse.com>, linux-btrfs@vger.kernel.org
In-Reply-To: <20261226104444.269805-1-caberliner@gmail.com>
References: <20261225170154.784839-1-caberliner@gmail.com>
	<20261225170154.784839-3-caberliner@gmail.com>
	<53e2c2dedb3db2a8dd4f4e2d05cd5976@gmail.com>
	<20261226064811.41427-1-caberliner@gmail.com>
	<6e8fd5585a12260e1f0bbb73b7b2eb66@gmail.com>
	<20261226104444.269805-1-caberliner@gmail.com>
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

Hi Christoph,

I gave it a try on top of 2/3 only (no 1/3) on for-next d175eb4783a2,
with CONFIG_BTRFS_EXPERIMENTAL=y and btrfs-progs v7.3 built with
--enable-experimental. The fs was raid1 + raid-stripe-tree on regular
loop devices, mounted with -o nodatasum.

Without the patch, the target device got the garbage from the source
and the md5 differed. With it, the new device had the original data,
in both runs I did. The patch applies cleanly on 2/3.

For the reproducer, 256M devices were too small here: btrfs replace
failed with "scrub: failed setting block group ro: -28". With 512M it
worked without changing anything else in your script. I did not test
the missing source device case.

Tested-by: Umer Saleem <umer.saleem.lke@gmail.com>
