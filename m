Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797614785;
	b=BJZ5aB3Oj64o2G6X/DcAWmAP0Nu6xcMOMq6ON6FYoRJM0CtGOnJzL0gJ/xvCwMeGbK/T
	 1FcaZhEin1wkqFTc6xBibq73sNmSx2isUSRxLg+TwW6wj3nPeForZq4hf8sqidadQSVGe
	 71NLnOZV03WdvOvWTeGI+WQza6HOqcRS1rrKV47svM2pNCWA4WX4W2r38OsaK54jAtXdX
	 dYUl3tGEpWaRQbH/I/617NtJFscozMaLdYpX3EBUX8W4co1eFVnH8vKRVV/3y0CrlzAan
	 OGp0bOlAFIDfE4NyDXhftSksZy66xSSR1PFXVeokYADBjyhvOzq0MGmhTZm/k+BWXZg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797614785;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=hzSbHIIsZHPL2l0CiK6KWzw3MApidS+0dbzJJwFy/CU=;
	b=Pn8QxTsk78WblmaJ8oeEgNVhp2/wOe5Lm9jRmAzLqRJlfcYQGo65DgMk8EN1pTYsdB3o
	 +M8mPPZ4h1nm5z1oC3MNPJll0ERJHZr/sliv/7XthsBRFiZm09j5IurLRPYAWrS2fz28y
	 7yEdHNlZgjuGA3YfPRwC1ImSXV2RBi/HesHFT3DYGYMgIht1ZGmwnVyTSBeCZoDBOaivW
	 ojWLvSF+NuuLKZp0fQWkU6V4xX6djiYHiJxflCNHbEjU5/Kz9jPZkKjYRcoqjEOr9Hxt0
	 c+4emPHffF5ghiaaPeTz9TkbUX/vxmBbnkFwkcgfzXI/1T5MJ13nUmt8Sy712DPxbeA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PhWi0YFq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2398B606A32D;
	Fri, 18 Dec 2026 17:26:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PhWi0YFq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B61DC1F000D9;
	Fri, 18 Dec 2026 17:26:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797614784;
	bh=hzSbHIIsZHPL2l0CiK6KWzw3MApidS+0dbzJJwFy/CU=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=PhWi0YFqdszg0WX101DUgRAvDVNZKByWS6VICNZ85UBHfFZ0c74TMcRXB/ro6YeFU
	 zNhd5vJnM15l6R9ubFyWaqTuByovQSp59KkozQFrHYN3uP2bv2ODd1sG4fwubKJGCH
	 FZs2F6y3GGnjSqM88Z/6wQGpIo/UEUPWBaNbavmyswv33DJWmynpR9Hvk/49JRYec3
	 ChDFYMZHW8bVo++3j2gcxG6d6E+IjUcFx2JrgHdk0851cuJ8vVabNpYBI8Wc1G7E8n
	 QkfI3odvuMCpvamg8ZbksPXuO8KiMSuG1eoJthtpanVWWb3DkpVT6snD1YIVjcq0bu
	 C0Wjzia33B3MA==
Date: Fri, 18 Dec 2026 09:26:24 -0800
From: Kees Cook <kees@kernel.org>
To: Andy Lutomirski <luto@amacapital.net>
Cc: Christian Brauner <brauner@kernel.org>,
	Andy Lutomirski <luto@kernel.org>, selinux@vger.kernel.org,
	apparmor@lists.ubuntu.com,
	"Hallgrimur H. Gunnarsson" <halg@google.com>,
	Serge Hallyn <sergeh@kernel.org>, Paul Moore <paul@paul-moore.com>,
	James Morris <jmorris@namei.org>,
	David Howells <dhowells@redhat.com>,
	Jarkko Sakkinen <jarkko@kernel.org>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	=?iso-8859-1?Q?Micka=EBl_Sala=FCn?= <mic@digikod.net>,
	Jonathan Calmels <jcalmels@3xx0.net>, Jann Horn <jannh@google.com>,
	=?iso-8859-1?Q?G=FCnther?= Noack <gnoack@google.com>,
	Singh KP <kpsingh@kernel.org>,
	Casey Schaufler <casey@schaufler-ca.com>,
	Linux FS Devel <linux-fsdevel@vger.kernel.org>,
	LSM List <linux-security-module@vger.kernel.org>,
	Linux API <linux-api@vger.kernel.org>, containers@lists.linux.dev,
	keyrings@vger.kernel.org,
	"open list:DOCUMENTATION" <linux-doc@vger.kernel.org>,
	linux-kselftest@vger.kernel.org,
	LKML <linux-kernel@vger.kernel.org>
Subject: Re: CLONE_CLEAR_NNP (Re: [PATCH v2 1/4] userns: introduce capability
 bounding set for user namespaces)
Message-ID: <1797613639.94342a57146408d7@kernel.org>
References: <20261210-winkt-yuppie-angezapft-4e63c719dbba@brauner>
 <8FC90E7A-1B1E-41AA-BE43-F4FCA330A65C@amacapital.net>
 <20261218-kernig-ringt-alzheimer-d481a59dfc60@brauner>
 <D9B2E81F-03FD-4661-88B0-DBDF7971C52D@kernel.org>
 <CALCETrVfvf6-jBAvGT=you0ccD+0kbpdWS1N4XT+Nm5tneinfw@mail.gmail.com>
X-Mailing-List: containers@lists.linux.dev
List-Id: <containers.lists.linux.dev>
List-Post: <mailto:containers@lists.linux.dev>
List-Help: <mailto:containers+help@lists.linux.dev>
List-Subscribe: <mailto:containers+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:containers+unsubscribe@lists.linux.dev>
List-Owner: <mailto:containers+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <CALCETrVfvf6-jBAvGT=you0ccD+0kbpdWS1N4XT+Nm5tneinfw@mail.gmail.com>

On Fri, Dec 18, 2026 at 08:16:21AM -0800, Andy Lutomirski wrote:
> It's useful because people want to run entire host systems with nnp
> set but still run non-nnp containers on them.  That needs an escape
> hatch.

I'd really like to do this without an escape hatch. What I like most
about NNP is that it's easy to reason about for mere mortals: once it's
set, neither the task nor anything it ever starts can gain privileges by
exec. Nobody has to know about user namespaces or LSMs to understand
that. It's also what we've documented since v3.5 ("cannot be unset"), and
others build on it. systemd.exec(5) calls it "the simplest and most
effective way to ensure that a process and its children can never elevate
privileges again". With CLONE_CLEAR_NNP, all of that gets an "unless",
and I really don't like it.

I think we can avoid it because NNP doesn't have to be set on the entire
host. PID 1 and the container manager are root with all capabilities
anyway, so there's nothing they could gain by exec. It's enough if
everything else gets it when it's started, which is what CLONE_NNP does:

  PID 1                               no NNP, but already privileged
  |-- sshd, user sessions, services   NNP, for good
  `-- container manager               no NNP, but already privileged
      |-- container                   no NNP, setuid works
      `-- container that wants it     NNP, for good

systemd can do that today. The problem is only that NoNewPrivileges= in
system.conf sets NNP on PID 1 itself, so "Individual units cannot disable
this option". As a default for all services, it can be turned off for the
one that needs it:

  /etc/systemd/system/service.d/10-nnp.conf:
    [Service]
    NoNewPrivileges=yes

  /etc/systemd/system/containerd.service.d/50-nnp.conf:
    [Service]
    NoNewPrivileges=no

Here's where a setuid-root "sudo" works with each of the two, tested with
systemd 262 as PID 1, on v7.3 with your two patches:

                                NNP on PID 1,      NNP on each service
                                CLONE_CLEAR_NNP    but the manager
  user session on the host      no                 no
  container with a userns       yes                yes
  container without a userns    no                 yes
  joining one, by setns()       no                 yes

So CLONE_CLEAR_NNP isn't even enough here. Docker and Kubernetes don't
use user namespaces unless they're asked to, and "docker exec" would need
a way to clear NNP in setns(), too.

What's left is rootless containers, since the user's session has NNP. But
setuid programs only matter there if more than one UID is mapped, and
newuidmap can't do that with NNP, because it gains its own privileges by
exec. So the session has to ask a service for the UIDs anyway, such as
systemd-nsresourced, and a service can start the container, too. In the
test, a small socket-activated one did that: it takes the UID from
SO_PEERCRED, creates the user namespace, and starts the container in it.

If it turns out that we must have the flag, then Smack is
still missing.  It also refuses to change labels on exec with NNP
(smack_bprm_creds_for_exec()), but only AppArmor and SELinux have the new
hook. With your patches, a task labeled "Sandbox" that runs a program
with SMACK64EXEC "Service" gets -EPERM with NNP, but runs as "Service"
after CLONE_CLEAR_NNP.

Is there a case that I've missed, and that only works with the flag? I
really really do not want to break the "never gets unset" contract.

-Kees

-- 
Kees Cook
